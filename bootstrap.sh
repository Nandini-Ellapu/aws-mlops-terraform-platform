#!/bin/bash

yum update -y
yum install python3 -y
pip3 install pandas scikit-learn joblib awscli

aws s3 cp s3://mlops-demo-bucket-03022026/dataset.csv /home/ec2-user/

cat <<EOF > /home/ec2-user/train.py
import pandas as pd
from sklearn.linear_model import LogisticRegression
import joblib

data = pd.read_csv("dataset.csv")
X = data[["feature1","feature2"]]
y = data["label"]

model = LogisticRegression()
model.fit(X,y)

joblib.dump(model,"model.joblib")
print("model trained")
EOF

cd /home/ec2-user
python3 train.py

aws s3 cp model.joblib s3://mlops-demo-bucket-03022026/
