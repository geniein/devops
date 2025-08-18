#!/bin/bash

#---------------------------------------------------
# Description
# gitlab-gitaly: Git repository에 대한 read/write 요청을 처리
# gitlab-sidekiq: 백그라운드 작업 큐 처리기
# gitlab-minio: 객체 저장소
# MAC M3에서 설치시 minio 컨테이너 이미지가 ARM 호환하지 않음 최신버전 사용시 gitlab script 비호환 
#---------------------------------------------------

# Helm Gitlab install
echo "[Helm] Install gitlab"


helm repo add gitlab https://charts.gitlab.io/
helm repo update

helm upgrade --install gitlab -f ./gitlab-values.yaml gitlab/gitlab -n gitlab --create-namespace

# Self Signed Certificate 사용시 CertManager Disable(TLS 포함)

