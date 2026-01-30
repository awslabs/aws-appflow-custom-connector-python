FROM public.ecr.aws/lambda/python:3.10

# Install git for pip dependencies
RUN yum install -y git && yum clean all

# Install the function's dependencies using file requirements.txt
COPY requirements.txt  .
RUN  pip3 install -r ./requirements.txt --target "${LAMBDA_TASK_ROOT}"

# Copy function code with proper package structure
COPY custom_connector_example ${LAMBDA_TASK_ROOT}/custom_connector_example
COPY custom_connector_sdk ${LAMBDA_TASK_ROOT}/custom_connector_sdk
COPY custom_connector_queryfilter ${LAMBDA_TASK_ROOT}/custom_connector_queryfilter

# Set the CMD to your handler
CMD [ "custom_connector_example.handlers.lambda_handler.salesforce_lambda_handler" ]
