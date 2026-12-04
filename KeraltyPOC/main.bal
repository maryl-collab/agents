import ballerina/http;
import sample.coverage_api;

listener http:Listener httpDefaultListener = http:getDefaultListener();

service CoverageAPIService on httpDefaultListener {
    resource function post coverageHeader(string? idPeticion, string codAplicacion, string? idTerminal, string? usuario, string fechaPeticion, string funcionNegocio, CoverageHeaderRequest payload) returns CoverageHeaderResponseArrayOk|http:NoContent|ErrorNotFound|ErrorNotAcceptable|ErrorInternalServerError|error {
        coverage_api:ConsultarEncabezadoCoverturaHeaders headers = {
            funcionNegocio,
            codAplicacion,
            fechaPeticion,
            usuario,
            idTerminal,
            idPeticion
        };
        coverage_api:CoverageHeaderRequest backendPayload = check payload.cloneWithType();
        coverage_api:CoverageHeaderResponse[]|coverage_api:Error backendResponse = check coverageApiClient->/coverageHeader.post(headers, backendPayload);
        if backendResponse is coverage_api:Error {
            ErrorNotFound errorResponse = {
                body: check backendResponse.cloneWithType()
            };
            return errorResponse;
        }
        if backendResponse.length() == 0 {
            return http:NO_CONTENT;
        }
        CoverageHeaderResponse[] responseBody = check backendResponse.cloneWithType();
        CoverageHeaderResponseArrayOk successResponse = {
            body: responseBody
        };
        return successResponse;
    }

    resource function post coverageRequest(string? idPeticion, string codAplicacion, string? idTerminal, string? usuario, string fechaPeticion, string funcionNegocio, string tipoConsulta, RequestCoverageEligibilityRequest payload) returns ResponseCoverageEligibilityRequestArrayOk|http:NoContent|ErrorNotFound|ErrorNotAcceptable|ErrorInternalServerError|error {
        coverage_api:ContactInformationPractitionerHeaders headers = {
            funcionNegocio,
            tipoConsulta,
            codAplicacion,
            fechaPeticion,
            usuario,
            idTerminal,
            idPeticion
        };
        coverage_api:RequestCoverageEligibilityRequest backendPayload = check payload.cloneWithType();
        coverage_api:ResponseCoverageEligibilityRequest[]|coverage_api:Error backendResponse = check coverageApiClient->/coverageRequest.post(headers, backendPayload);
        if backendResponse is coverage_api:Error {
            ErrorNotFound errorResponse = {
                body: check backendResponse.cloneWithType()
            };
            return errorResponse;
        }
        if backendResponse.length() == 0 {
            return http:NO_CONTENT;
        }
        ResponseCoverageEligibilityRequest[] responseBody = check backendResponse.cloneWithType();
        ResponseCoverageEligibilityRequestArrayOk successResponse = {
            body: responseBody
        };
        return successResponse;
    }
}
