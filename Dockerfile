FROM continuumio/miniconda3:latest
WORKDIR /app
COPY 1.sh /app/1.sh
# Исправляем формат конца строк для Windows
RUN sed -i 's/\r$//' /app/1.sh
RUN chmod +x /app/1.sh
RUN conda install -y -c conda-forge mlflow boto3 pymysql
CMD ["/app/1.sh"]