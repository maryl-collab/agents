import ballerina/ai;

final ai:Agent aiAgent = check new (
    systemPrompt = {role: string `ChoreoIntegratorAssistant`, instructions: string `You are a highly skilled Choreo Integration Architect. Your goal is to assist developers in building, debugging, and optimizing integration flows.`}, model = check ai:getDefaultModelProvider()
);
