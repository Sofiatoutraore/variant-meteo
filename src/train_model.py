#!/usr/bin/env python3
import argparse, os
import pandas as pd
import joblib
from sklearn.model_selection import train_test_split
from sklearn.metrics import roc_auc_score, average_precision_score
from sklearn.ensemble import RandomForestClassifier

def parse_args():
    ap = argparse.ArgumentParser(description="Train simple model on variant features (dummy labels).")
    ap.add_argument('--csv', required=True, help='Input features CSV')
    ap.add_argument('--dest', required=True, help='Output model path (.pkl)')
    return ap.parse_args()

def main():
    args = parse_args()
    df = pd.read_csv(args.csv)
    # Dummy labels: mark QUAL>=50 & DP>=15 as 1 (placeholder until ClinVar join)
    df['label'] = ((df['qual'].fillna(0) >= 50) & (df['dp'].fillna(0) >= 15)).astype(int)
    X = df[['qual','dp','is_transition','alt_len']].fillna(0)
    y = df['label']
    Xtr, Xte, ytr, yte = train_test_split(X, y, test_size=0.3, random_state=42, stratify=y)
    clf = RandomForestClassifier(n_estimators=200, random_state=42, n_jobs=-1)
    clf.fit(Xtr, ytr)
    proba = clf.predict_proba(Xte)[:,1]
    auc = roc_auc_score(yte, proba)
    pr  = average_precision_score(yte, proba)
    os.makedirs(os.path.dirname(args.dest), exist_ok=True)
    joblib.dump(clf, args.dest)
    print(f"Saved model -> {args.dest} | AUROC={auc:.3f} | AUPRC={pr:.3f}")

if __name__ == '__main__':
    main()
