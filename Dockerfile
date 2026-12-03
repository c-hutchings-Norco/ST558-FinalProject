FROM rocker/shiny-verse:latest

RUN apt-get update && apt-get install -y \
    sudo \
    pandoc \
    libcurl4-gnutls-dev \
    libcairo2-dev \
    libxt-dev \
    libssl-dev \
    libssh2-1-dev \
    libsodium-dev

RUN R -e "install.packages('plumber', repos='https://cran.rstudio.com/')"
RUN R -e "install.packages('tidymodels', repos='https://cran.rstudio.com/')"
RUN R -e "install.packages('tidyverse', repos='https://cran.rstudio.com/')"
RUN R -e "install.packages('ranger', repos='https://cran.rstudio.com/')"

COPY Student_Risk/plumber.R Student_risk.R
COPY student_dropout_risk_2026.csv student_dropout_risk_2026.csv
COPY final_rf_model.rds final_rf_model.rds

EXPOSE 8000

CMD ["R", "-e", "pr <- plumber::plumb('Student_risk.R'); pr$run(host='0.0.0.0', port=8000)"]