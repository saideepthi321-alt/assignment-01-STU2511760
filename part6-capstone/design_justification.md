## Storage Systems

In this architecture, different storage systems are used based on the type of data and use case.

For raw data storage, I used a Data Lake (such as S3 or HDFS). This is because the hospital generates different types of data like structured records (EHR, billing), unstructured text (doctor notes), and real-time streams (ICU vitals). A data lake can store all formats in a scalable and cost-effective way.

For reporting purposes, I used a Data Warehouse (like Snowflake or BigQuery). The warehouse stores cleaned and structured data which is suitable for generating monthly reports such as bed occupancy and department costs. It supports fast SQL queries and aggregations.

For natural language querying, I used a Vector Database (like FAISS or Pinecone). Doctor notes and patient history are converted into embeddings and stored here. This enables semantic search, so doctors can ask questions in plain English and get relevant answers.

For real-time ICU monitoring, I used Apache Kafka along with real-time storage. Kafka helps in streaming continuous data like heart rate and oxygen levels. This ensures low latency and supports real-time dashboards and alerts.

Finally, for prediction, the Data Lake feeds into an ML model, where processed historical data is used to predict patient readmission risk.



## OLTP vs OLAP Boundary

In this design, the OLTP system includes systems like EHR, ICU devices, and billing systems. These systems handle day-to-day operations such as recording patient data, updating treatments, and capturing transactions. They are optimized for fast inserts and updates.

The OLAP system begins from the Data Lake onwards. Once data is ingested through ETL pipelines into the Data Lake, it is no longer part of transactional processing. Instead, it is used for analysis, reporting, and machine learning.

The Data Warehouse is clearly part of the OLAP layer, as it is used for analytical queries and dashboards. Similarly, the ML models and vector database are also part of the analytical system since they process historical data to generate insights.

So, the boundary between OLTP and OLAP lies at the data ingestion stage (ETL layer), where operational data is transformed and moved into analytical storage.

## Trade-offs

One major trade-off in this design is between data freshness and system complexity.

To support both batch processing (for reports and ML models) and real-time streaming (for ICU monitoring), the architecture becomes more complex. We need separate pipelines for batch (ETL) and streaming (Kafka), which increases maintenance effort.

Also, batch data in the Data Warehouse may not always be up-to-date compared to real-time data, leading to slight delays in reporting.

To mitigate this, we can use a lambda or hybrid architecture, where both batch and real-time data are combined. Important metrics can be updated more frequently using micro-batching. Additionally, proper monitoring and automation tools can reduce operational complexity.

This trade-off ensures that we get both accurate historical insights and real-time responsiveness, which is critical in a hospital system.