const functions = require("firebase-functions");
const admin = require("firebase-admin");
// do not call admin.initializeApp() per your note

exports.approveCwAllocations = functions.https.onCall(async (data, context) => {
  try {
    // optional auth
    if (!context.auth) {
      throw new functions.https.HttpsError(
        "unauthenticated",
        "Authentication required.",
      );
    }

    // ---- Rehydrate a DocumentReference from client JSON ----
    const getAdvrefDocRef = () => {
      // 1) advref is a string path
      if (typeof data?.advref === "string" && data.advref.trim()) {
        return admin.firestore().doc(data.advref.trim());
      }
      // 2) advref is an object with .path (your JSON)
      if (data?.advref?.path && typeof data.advref.path === "string") {
        return admin.firestore().doc(data.advref.path.trim());
      }
      // 3) advrefPath provided separately
      if (typeof data?.advrefPath === "string" && data.advrefPath.trim()) {
        return admin.firestore().doc(data.advrefPath.trim());
      }
      return null;
    };

    const advrefDoc = getAdvrefDocRef();
    if (!advrefDoc) {
      throw new functions.https.HttpsError(
        "invalid-argument",
        "Provide 'advref' as a string path or an object with a 'path' field. Example: { advref: { path: 'Advertisement/EoFPoT7cwESK8X1S6l4Z' } }",
      );
    }

    const db = admin.firestore();
    const COLLECTION = "NewspaperJobAllocation"; // change if different

    // IMPORTANT: This matches only if 'adref' field in Firestore is a DocumentReference
    const snap = await db
      .collection(COLLECTION)
      .where("adref", "==", advrefDoc)
      .get();

    if (snap.empty) {
      // Helpful diagnostics so you can see what was received
      console.log("No matches for advrefDoc.path =", advrefDoc.path);
      return {
        updatedCount: 0,
        message: "No matching documents.",
        advrefPath: advrefDoc.path,
      };
    }

    const updateData = {
      aprovedcw: true,
      timeofallotment: admin.firestore.FieldValue.serverTimestamp(),
    };

    // Batch in chunks of 500
    const docs = snap.docs;
    let updatedCount = 0;
    for (let i = 0; i < docs.length; i += 500) {
      const batch = db.batch();
      docs.slice(i, i + 500).forEach((d) => batch.update(d.ref, updateData));
      await batch.commit();
      updatedCount += Math.min(500, docs.length - i);
    }

    return {
      updatedCount,
      message: `Updated ${updatedCount} document(s) for advref=${advrefDoc.path}.`,
    };
  } catch (err) {
    console.error("approveCwAllocations error:", err);
    if (err instanceof functions.https.HttpsError) throw err;
    throw new functions.https.HttpsError(
      "internal",
      err?.message || "Internal error",
    );
  }
});
