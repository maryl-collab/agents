import sample.coverage_api;

configurable string backendServiceUrl = "https://virtserver.swaggerhub.com/Keralty1/coverage-api/V.1.0.2";

final coverage_api:Client coverageApiClient = check new (serviceUrl = backendServiceUrl);
