\# Домашняя работа "Docker и микросервисная архитектура"



\## Выполненные задачи:



1\. Создан Dockerfile на основе образа continuumio/miniconda3:latest

2\. Рабочей папкой установлена /app

3\. Создан и скопирован файл 1.sh с выводом "Hello Netology"

4\. Файлу 1.sh выданы права на исполнение

5\. Установлены пакеты Python: mlflow, boto3, pymysql

6\. Собран образ с тегом netology-ml:netology-ml



\## Dockerfile:



```dockerfile

FROM continuumio/miniconda3:latest

WORKDIR /app

COPY 1.sh /app/1.sh

RUN sed -i 's/\\r$//' /app/1.sh

RUN chmod +x /app/1.sh

RUN conda install -y -c conda-forge mlflow boto3 pymysql

CMD \["/app/1.sh"]



\# Команды для сборки и запуска

\# Сборка образа

docker build -t netology-ml:netology-ml .



\# Запуск контейнера

docker run netology-ml:netology-ml





\[+] Building 366.8s (11/11) FINISHED                                                                                                                              docker:desktop-linux

&nbsp;=> \[internal] load build definition from Dockerfile                                                                                                                              0.0s

&nbsp;=> => transferring dockerfile: 315B                                                                                                                                              0.0s

&nbsp;=> \[internal] load metadata for docker.io/continuumio/miniconda3:latest                                                                                                          1.4s

&nbsp;=> \[internal] load .dockerignore                                                                                                                                                 0.0s

&nbsp;=> => transferring context: 2B                                                                                                                                                   0.0s

&nbsp;=> \[1/6] FROM docker.io/continuumio/miniconda3:latest@sha256:4a2425c3ca891633e5a27280120f3fb6d5960a0f509b7594632cdd5bb8cbaea8                                                    0.0s

&nbsp;=> => resolve docker.io/continuumio/miniconda3:latest@sha256:4a2425c3ca891633e5a27280120f3fb6d5960a0f509b7594632cdd5bb8cbaea8                                                    0.0s

&nbsp;=> \[internal] load build context                                                                                                                                                 0.0s

&nbsp;=> => transferring context: 25B                                                                                                                                                  0.0s

&nbsp;=> CACHED \[2/6] WORKDIR /app                                                                                                                                                     0.0s

&nbsp;=> CACHED \[3/6] COPY 1.sh /app/1.sh                                                                                                                                              0.0s

&nbsp;=> \[4/6] RUN sed -i 's/\\r$//' /app/1.sh                                                                                                                                          0.5s

&nbsp;=> \[5/6] RUN chmod +x /app/1.sh                                                                                                                                                  0.4s

&nbsp;=> \[6/6] RUN conda install -y -c conda-forge mlflow boto3 pymysql                                                                                                              208.6s

&nbsp;=> exporting to image                                                                                                                                                          155.4s

&nbsp;=> => exporting layers                                                                                                                                                          96.0s

&nbsp;=> => exporting manifest sha256:3daf7e4dbf722ad29a3102e68ba38dceac1efdf57e8170d81e9c0ba0c12a9be2                                                                                 0.0s

&nbsp;=> => exporting config sha256:6494f5e2472b16b0281dc0b6e612bfe751fb82a65e72b259e463228371972c84                                                                                   0.0s

&nbsp;=> => exporting attestation manifest sha256:4006861b0a6012f941447019c16d16349bebad9988b5d811ddd065afc94542e2                                                                     0.0s

&nbsp;=> => exporting manifest list sha256:d0e2f1a3eccc1418dd67ca2f0c408e89b513f90714f81e2930c1c252afdc6d1f                                                                            0.0s

&nbsp;=> => naming to docker.io/library/netology-ml:netology-ml                                                                                                                        0.0s

&nbsp;=> => unpacking to docker.io/library/netology-ml:netology-ml                                                                                                                    59.2s



C:\\docker-netology>docker run netology-ml:netology-ml

Hello Netology

