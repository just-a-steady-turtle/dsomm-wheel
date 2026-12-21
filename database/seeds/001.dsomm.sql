PRAGMA foreign_keys = ON;
BEGIN TRANSACTION;
INSERT INTO tenant (uid, name) VALUES ('94839371-f311-42f7-82b1-75c1e1998f6c', "Accolades");
INSERT INTO dimension (id, name)
            VALUES (0, 'Agentic AI');
INSERT INTO category (id, dimension_id, name)
                VALUES (0, 0, 'Data Protection');
INSERT INTO activity (uid, category_id, name, level)
                    VALUES ('dc62d384-0b9c-47d9-b7a5-9d82e53642ba', 0, 'Basic data leak prevention', 2);
INSERT INTO activity_assessment (tenant_uid, activity_uid, status, criticality)
                    VALUES ('94839371-f311-42f7-82b1-75c1e1998f6c', 'dc62d384-0b9c-47d9-b7a5-9d82e53642ba', 0, 1);
INSERT INTO activity (uid, category_id, name, level)
                    VALUES ('0012e51c-a068-4549-a4d5-d1957b52676f', 0, 'Input validation for AI systems', 3);
INSERT INTO activity_assessment (tenant_uid, activity_uid, status, criticality)
                    VALUES ('94839371-f311-42f7-82b1-75c1e1998f6c', '0012e51c-a068-4549-a4d5-d1957b52676f', 0, 1);
INSERT INTO activity (uid, category_id, name, level)
                    VALUES ('8d5ce64e-ebf0-45ab-93cb-d592287e3023', 0, 'Automated data leak detection for AI interactions', 4);
INSERT INTO activity_assessment (tenant_uid, activity_uid, status, criticality)
                    VALUES ('94839371-f311-42f7-82b1-75c1e1998f6c', '8d5ce64e-ebf0-45ab-93cb-d592287e3023', 0, 1);
INSERT INTO activity (uid, category_id, name, level)
                    VALUES ('51a63793-c2c5-4438-bfd6-b7dee604a76d', 0, 'Hallucination detection for AI responses', 4);
INSERT INTO activity_assessment (tenant_uid, activity_uid, status, criticality)
                    VALUES ('94839371-f311-42f7-82b1-75c1e1998f6c', '51a63793-c2c5-4438-bfd6-b7dee604a76d', 0, 1);
INSERT INTO activity (uid, category_id, name, level)
                    VALUES ('24990a5e-b0e6-4e2c-b06b-4e9f0d6f7b21', 0, 'Secure output handling in AI applications', 4);
INSERT INTO activity_assessment (tenant_uid, activity_uid, status, criticality)
                    VALUES ('94839371-f311-42f7-82b1-75c1e1998f6c', '24990a5e-b0e6-4e2c-b06b-4e9f0d6f7b21', 0, 1);
INSERT INTO activity (uid, category_id, name, level)
                    VALUES ('106622af-8969-4d9b-81ad-86d8e2bfd631', 0, 'Protection of agent memory against poisoning', 5);
INSERT INTO activity_assessment (tenant_uid, activity_uid, status, criticality)
                    VALUES ('94839371-f311-42f7-82b1-75c1e1998f6c', '106622af-8969-4d9b-81ad-86d8e2bfd631', 0, 1);
INSERT INTO category (id, dimension_id, name)
                VALUES (1, 0, 'Guidance');
INSERT INTO activity (uid, category_id, name, level)
                    VALUES ('51ebc877-c4fd-4b50-9305-320152242ddf', 1, 'Static load of security rules', 1);
INSERT INTO activity_assessment (tenant_uid, activity_uid, status, criticality)
                    VALUES ('94839371-f311-42f7-82b1-75c1e1998f6c', '51ebc877-c4fd-4b50-9305-320152242ddf', 0, 1);
INSERT INTO activity (uid, category_id, name, level)
                    VALUES ('a511a9a9-1b75-4dfd-8a4f-e516e8096150', 1, 'AI usage policy', 2);
INSERT INTO activity_assessment (tenant_uid, activity_uid, status, criticality)
                    VALUES ('94839371-f311-42f7-82b1-75c1e1998f6c', 'a511a9a9-1b75-4dfd-8a4f-e516e8096150', 0, 1);
INSERT INTO activity (uid, category_id, name, level)
                    VALUES ('364123db-b41c-431a-94a0-dfd8236b2daa', 1, 'Instructed load of security rules', 2);
INSERT INTO activity_assessment (tenant_uid, activity_uid, status, criticality)
                    VALUES ('94839371-f311-42f7-82b1-75c1e1998f6c', '364123db-b41c-431a-94a0-dfd8236b2daa', 0, 1);
INSERT INTO activity (uid, category_id, name, level)
                    VALUES ('c1f02ad7-e97e-4c87-b827-7542793ddb0a', 1, 'Inventory of AI agents', 2);
INSERT INTO activity_assessment (tenant_uid, activity_uid, status, criticality)
                    VALUES ('94839371-f311-42f7-82b1-75c1e1998f6c', 'c1f02ad7-e97e-4c87-b827-7542793ddb0a', 0, 1);
INSERT INTO activity (uid, category_id, name, level)
                    VALUES ('ac152a8d-2628-4db1-a7d6-6d75031bb40e', 1, 'Language and framework specific security rules', 2);
INSERT INTO activity_assessment (tenant_uid, activity_uid, status, criticality)
                    VALUES ('94839371-f311-42f7-82b1-75c1e1998f6c', 'ac152a8d-2628-4db1-a7d6-6d75031bb40e', 0, 1);
INSERT INTO activity (uid, category_id, name, level)
                    VALUES ('923a2a23-d63b-421c-926a-191d1dd5f570', 1, 'Spec-driven development', 2);
INSERT INTO activity_assessment (tenant_uid, activity_uid, status, criticality)
                    VALUES ('94839371-f311-42f7-82b1-75c1e1998f6c', '923a2a23-d63b-421c-926a-191d1dd5f570', 0, 1);
INSERT INTO activity (uid, category_id, name, level)
                    VALUES ('1caad69c-316c-422a-a56b-04ad6f6cc306', 1, 'Threat modeling rule', 2);
INSERT INTO activity_assessment (tenant_uid, activity_uid, status, criticality)
                    VALUES ('94839371-f311-42f7-82b1-75c1e1998f6c', '1caad69c-316c-422a-a56b-04ad6f6cc306', 0, 1);
INSERT INTO activity (uid, category_id, name, level)
                    VALUES ('84ba7525-857e-4849-98ba-5fada1a1454d', 1, 'Audit logging of AI agent actions', 3);
INSERT INTO activity_assessment (tenant_uid, activity_uid, status, criticality)
                    VALUES ('94839371-f311-42f7-82b1-75c1e1998f6c', '84ba7525-857e-4849-98ba-5fada1a1454d', 0, 1);
INSERT INTO activity (uid, category_id, name, level)
                    VALUES ('44a195ec-da9e-4fd4-be6d-a5a688852cf7', 1, 'Decommissioning of AI agents', 3);
INSERT INTO activity_assessment (tenant_uid, activity_uid, status, criticality)
                    VALUES ('94839371-f311-42f7-82b1-75c1e1998f6c', '44a195ec-da9e-4fd4-be6d-a5a688852cf7', 0, 1);
INSERT INTO activity (uid, category_id, name, level)
                    VALUES ('399c5b7f-1310-4841-89f7-16daff2fe3ef', 1, 'Evaluation of the trust of used AI components', 3);
INSERT INTO activity_assessment (tenant_uid, activity_uid, status, criticality)
                    VALUES ('94839371-f311-42f7-82b1-75c1e1998f6c', '399c5b7f-1310-4841-89f7-16daff2fe3ef', 0, 1);
INSERT INTO activity (uid, category_id, name, level)
                    VALUES ('5a1cd6cd-ebd0-4e70-b314-37b8ab0b7d8d', 1, 'Threat modeling of AI components', 3);
INSERT INTO activity_assessment (tenant_uid, activity_uid, status, criticality)
                    VALUES ('94839371-f311-42f7-82b1-75c1e1998f6c', '5a1cd6cd-ebd0-4e70-b314-37b8ab0b7d8d', 0, 1);
INSERT INTO activity (uid, category_id, name, level)
                    VALUES ('0d617373-e48f-4bbe-9792-a1bd82b25c54', 1, 'Tripwires for AI agent environments', 3);
INSERT INTO activity_assessment (tenant_uid, activity_uid, status, criticality)
                    VALUES ('94839371-f311-42f7-82b1-75c1e1998f6c', '0d617373-e48f-4bbe-9792-a1bd82b25c54', 0, 1);
INSERT INTO activity (uid, category_id, name, level)
                    VALUES ('99049c0a-400f-4c58-986c-ab448ca8e0fc', 1, 'Anomaly detection for AI agent behavior', 4);
INSERT INTO activity_assessment (tenant_uid, activity_uid, status, criticality)
                    VALUES ('94839371-f311-42f7-82b1-75c1e1998f6c', '99049c0a-400f-4c58-986c-ab448ca8e0fc', 0, 1);
INSERT INTO activity (uid, category_id, name, level)
                    VALUES ('862d08a4-7299-4b2c-9d38-8fcaade66d3e', 1, 'Dynamic load of security rules', 4);
INSERT INTO activity_assessment (tenant_uid, activity_uid, status, criticality)
                    VALUES ('94839371-f311-42f7-82b1-75c1e1998f6c', '862d08a4-7299-4b2c-9d38-8fcaade66d3e', 0, 1);
INSERT INTO activity (uid, category_id, name, level)
                    VALUES ('3bbd6dd9-0821-426c-8a19-41737ed61459', 1, 'Automated containment of anomalous AI agents', 5);
INSERT INTO activity_assessment (tenant_uid, activity_uid, status, criticality)
                    VALUES ('94839371-f311-42f7-82b1-75c1e1998f6c', '3bbd6dd9-0821-426c-8a19-41737ed61459', 0, 1);
INSERT INTO category (id, dimension_id, name)
                VALUES (2, 0, 'Isolation');
INSERT INTO activity (uid, category_id, name, level)
                    VALUES ('4debe8ea-f54a-4a00-a1cb-6fad9e571a88', 2, 'Usage of sandboxing for AI agents', 1);
INSERT INTO activity_assessment (tenant_uid, activity_uid, status, criticality)
                    VALUES ('94839371-f311-42f7-82b1-75c1e1998f6c', '4debe8ea-f54a-4a00-a1cb-6fad9e571a88', 0, 1);
INSERT INTO activity (uid, category_id, name, level)
                    VALUES ('4a618049-19da-4e20-b933-81f203ecd4d2', 2, 'Permission management for AI agents', 2);
INSERT INTO activity_assessment (tenant_uid, activity_uid, status, criticality)
                    VALUES ('94839371-f311-42f7-82b1-75c1e1998f6c', '4a618049-19da-4e20-b933-81f203ecd4d2', 0, 1);
INSERT INTO activity (uid, category_id, name, level)
                    VALUES ('64aef733-bfb0-4df4-95de-bcecf668605d', 2, 'Rate limiting and resource budgets for AI systems', 2);
INSERT INTO activity_assessment (tenant_uid, activity_uid, status, criticality)
                    VALUES ('94839371-f311-42f7-82b1-75c1e1998f6c', '64aef733-bfb0-4df4-95de-bcecf668605d', 0, 1);
INSERT INTO activity (uid, category_id, name, level)
                    VALUES ('859c71b6-110f-40a9-9c98-20e8314ebdb7', 2, 'Untrusted workspace handling for AI agents', 2);
INSERT INTO activity_assessment (tenant_uid, activity_uid, status, criticality)
                    VALUES ('94839371-f311-42f7-82b1-75c1e1998f6c', '859c71b6-110f-40a9-9c98-20e8314ebdb7', 0, 1);
INSERT INTO activity (uid, category_id, name, level)
                    VALUES ('c01906d5-4db2-4a9d-a692-63928ff6575c', 2, 'Enforcement of guardrails outside the reach of AI agents', 3);
INSERT INTO activity_assessment (tenant_uid, activity_uid, status, criticality)
                    VALUES ('94839371-f311-42f7-82b1-75c1e1998f6c', 'c01906d5-4db2-4a9d-a692-63928ff6575c', 0, 1);
INSERT INTO activity (uid, category_id, name, level)
                    VALUES ('45f722b2-25b4-472a-a743-f7207a77b5c9', 2, 'Least privilege on external systems for AI agents', 3);
INSERT INTO activity_assessment (tenant_uid, activity_uid, status, criticality)
                    VALUES ('94839371-f311-42f7-82b1-75c1e1998f6c', '45f722b2-25b4-472a-a743-f7207a77b5c9', 0, 1);
INSERT INTO activity (uid, category_id, name, level)
                    VALUES ('951e6090-057b-4dc4-8b4f-18c6adcfc1ab', 2, 'Network isolation for AI agents', 3);
INSERT INTO activity_assessment (tenant_uid, activity_uid, status, criticality)
                    VALUES ('94839371-f311-42f7-82b1-75c1e1998f6c', '951e6090-057b-4dc4-8b4f-18c6adcfc1ab', 0, 1);
INSERT INTO activity (uid, category_id, name, level)
                    VALUES ('cd1cb2bd-4bd6-4b9f-beaa-921fe9ea9576', 2, 'Human approval for irreversible AI agent actions', 4);
INSERT INTO activity_assessment (tenant_uid, activity_uid, status, criticality)
                    VALUES ('94839371-f311-42f7-82b1-75c1e1998f6c', 'cd1cb2bd-4bd6-4b9f-beaa-921fe9ea9576', 0, 1);
INSERT INTO activity (uid, category_id, name, level)
                    VALUES ('abe74dfd-d554-4ec5-8b94-f75d352afaaa', 2, 'Trust boundaries between AI agents', 4);
INSERT INTO activity_assessment (tenant_uid, activity_uid, status, criticality)
                    VALUES ('94839371-f311-42f7-82b1-75c1e1998f6c', 'abe74dfd-d554-4ec5-8b94-f75d352afaaa', 0, 1);
INSERT INTO category (id, dimension_id, name)
                VALUES (3, 0, 'Verification');
INSERT INTO activity (uid, category_id, name, level)
                    VALUES ('1bd1308d-ae3b-499a-ae81-818993571f52', 3, 'Human review of AI generated plans', 2);
INSERT INTO activity_assessment (tenant_uid, activity_uid, status, criticality)
                    VALUES ('94839371-f311-42f7-82b1-75c1e1998f6c', '1bd1308d-ae3b-499a-ae81-818993571f52', 0, 1);
INSERT INTO activity (uid, category_id, name, level)
                    VALUES ('09307f26-bf34-49c2-828e-649130876978', 3, 'Human review of AI generated specifications', 2);
INSERT INTO activity_assessment (tenant_uid, activity_uid, status, criticality)
                    VALUES ('94839371-f311-42f7-82b1-75c1e1998f6c', '09307f26-bf34-49c2-828e-649130876978', 0, 1);
INSERT INTO activity (uid, category_id, name, level)
                    VALUES ('63e82b31-4167-480d-a22b-baf8ef79af61', 3, 'Self-verification of AI generated changes', 2);
INSERT INTO activity_assessment (tenant_uid, activity_uid, status, criticality)
                    VALUES ('94839371-f311-42f7-82b1-75c1e1998f6c', '63e82b31-4167-480d-a22b-baf8ef79af61', 0, 1);
INSERT INTO activity (uid, category_id, name, level)
                    VALUES ('10362082-f48f-4218-be08-4ab78e589df0', 3, 'Static and dynamic analysis of AI generated code', 2);
INSERT INTO activity_assessment (tenant_uid, activity_uid, status, criticality)
                    VALUES ('94839371-f311-42f7-82b1-75c1e1998f6c', '10362082-f48f-4218-be08-4ab78e589df0', 0, 1);
INSERT INTO activity (uid, category_id, name, level)
                    VALUES ('df2db3f4-bae6-448e-844e-9562a4eabc39', 3, 'Validation of AI-suggested dependencies', 2);
INSERT INTO activity_assessment (tenant_uid, activity_uid, status, criticality)
                    VALUES ('94839371-f311-42f7-82b1-75c1e1998f6c', 'df2db3f4-bae6-448e-844e-9562a4eabc39', 0, 1);
INSERT INTO activity (uid, category_id, name, level)
                    VALUES ('d6bc0b7f-fd98-49fe-b66c-7c5fa70452c6', 3, 'Human review of AI generated code', 3);
INSERT INTO activity_assessment (tenant_uid, activity_uid, status, criticality)
                    VALUES ('94839371-f311-42f7-82b1-75c1e1998f6c', 'd6bc0b7f-fd98-49fe-b66c-7c5fa70452c6', 0, 1);
INSERT INTO activity (uid, category_id, name, level)
                    VALUES ('c548df0b-0964-4fad-9f98-28fcd7442011', 3, 'No verification bypass for AI generated code', 3);
INSERT INTO activity_assessment (tenant_uid, activity_uid, status, criticality)
                    VALUES ('94839371-f311-42f7-82b1-75c1e1998f6c', 'c548df0b-0964-4fad-9f98-28fcd7442011', 0, 1);
INSERT INTO activity (uid, category_id, name, level)
                    VALUES ('fea96e68-de10-4a62-9df0-4727f700a4a0', 3, 'Security test generation with AI', 3);
INSERT INTO activity_assessment (tenant_uid, activity_uid, status, criticality)
                    VALUES ('94839371-f311-42f7-82b1-75c1e1998f6c', 'fea96e68-de10-4a62-9df0-4727f700a4a0', 0, 1);
INSERT INTO activity (uid, category_id, name, level)
                    VALUES ('db390bba-3a49-4b1f-9982-c7d79fe88ea1', 3, 'Continuous detection of compromised AI components', 4);
INSERT INTO activity_assessment (tenant_uid, activity_uid, status, criticality)
                    VALUES ('94839371-f311-42f7-82b1-75c1e1998f6c', 'db390bba-3a49-4b1f-9982-c7d79fe88ea1', 0, 1);
INSERT INTO activity (uid, category_id, name, level)
                    VALUES ('30e29dfc-2bb8-4fe1-bc7e-b3a9ade1ee9e', 3, 'Drift detection for agent instructions and guardrails', 5);
INSERT INTO activity_assessment (tenant_uid, activity_uid, status, criticality)
                    VALUES ('94839371-f311-42f7-82b1-75c1e1998f6c', '30e29dfc-2bb8-4fe1-bc7e-b3a9ade1ee9e', 0, 1);
INSERT INTO dimension (id, name)
            VALUES (1, 'Build and Deployment');
INSERT INTO category (id, dimension_id, name)
                VALUES (4, 1, 'Build');
INSERT INTO activity (uid, category_id, name, level)
                    VALUES ('f6f7737f-25a9-4317-8de2-09bf59f29b5b', 4, 'Defined build process', 1);
INSERT INTO activity_assessment (tenant_uid, activity_uid, status, criticality)
                    VALUES ('94839371-f311-42f7-82b1-75c1e1998f6c', 'f6f7737f-25a9-4317-8de2-09bf59f29b5b', 0, 1);
INSERT INTO activity (uid, category_id, name, level)
                    VALUES ('a340f46b-6360-4cb8-847b-a0d3483d09d3', 4, 'Building and testing of artifacts in virtualized environments', 2);
INSERT INTO activity_assessment (tenant_uid, activity_uid, status, criticality)
                    VALUES ('94839371-f311-42f7-82b1-75c1e1998f6c', 'a340f46b-6360-4cb8-847b-a0d3483d09d3', 0, 1);
INSERT INTO activity (uid, category_id, name, level)
                    VALUES ('f3c4971e-9f4d-4e59-8ed0-f0bdb6262477', 4, 'Pinning of artifacts', 2);
INSERT INTO activity_assessment (tenant_uid, activity_uid, status, criticality)
                    VALUES ('94839371-f311-42f7-82b1-75c1e1998f6c', 'f3c4971e-9f4d-4e59-8ed0-f0bdb6262477', 0, 1);
INSERT INTO activity (uid, category_id, name, level)
                    VALUES ('2858ac12-0179-40d9-9acf-1b839c030473', 4, 'SBOM of components', 2);
INSERT INTO activity_assessment (tenant_uid, activity_uid, status, criticality)
                    VALUES ('94839371-f311-42f7-82b1-75c1e1998f6c', '2858ac12-0179-40d9-9acf-1b839c030473', 0, 1);
INSERT INTO activity (uid, category_id, name, level)
                    VALUES ('9f107927-61e9-4574-85ad-3f2b4bca8665', 4, 'Signing of code', 3);
INSERT INTO activity_assessment (tenant_uid, activity_uid, status, criticality)
                    VALUES ('94839371-f311-42f7-82b1-75c1e1998f6c', '9f107927-61e9-4574-85ad-3f2b4bca8665', 0, 1);
INSERT INTO activity (uid, category_id, name, level)
                    VALUES ('5786959d-0c6f-46a6-8e1c-a32ff1a50222', 4, 'Signing of artifacts', 5);
INSERT INTO activity_assessment (tenant_uid, activity_uid, status, criticality)
                    VALUES ('94839371-f311-42f7-82b1-75c1e1998f6c', '5786959d-0c6f-46a6-8e1c-a32ff1a50222', 0, 1);
INSERT INTO category (id, dimension_id, name)
                VALUES (5, 1, 'Deployment');
INSERT INTO activity (uid, category_id, name, level)
                    VALUES ('67e1a9aa-9fbf-4ec5-a2de-400f01960c51', 5, 'Automated deployment process', 1);
INSERT INTO activity_assessment (tenant_uid, activity_uid, status, criticality)
                    VALUES ('94839371-f311-42f7-82b1-75c1e1998f6c', '67e1a9aa-9fbf-4ec5-a2de-400f01960c51', 0, 1);
INSERT INTO activity (uid, category_id, name, level)
                    VALUES ('74938a3f-1269-49b9-9d0f-c43a79a1985a', 5, 'Defined deployment process', 1);
INSERT INTO activity_assessment (tenant_uid, activity_uid, status, criticality)
                    VALUES ('94839371-f311-42f7-82b1-75c1e1998f6c', '74938a3f-1269-49b9-9d0f-c43a79a1985a', 0, 1);
INSERT INTO activity (uid, category_id, name, level)
                    VALUES ('2a44b708-734f-4463-b0cb-86dc46344b2f', 5, 'Inventory of production components', 1);
INSERT INTO activity_assessment (tenant_uid, activity_uid, status, criticality)
                    VALUES ('94839371-f311-42f7-82b1-75c1e1998f6c', '2a44b708-734f-4463-b0cb-86dc46344b2f', 0, 1);
INSERT INTO activity (uid, category_id, name, level)
                    VALUES ('da4ff665-dcb9-4e93-9d20-48cdedc50fc2', 5, 'Defined decommissioning process', 2);
INSERT INTO activity_assessment (tenant_uid, activity_uid, status, criticality)
                    VALUES ('94839371-f311-42f7-82b1-75c1e1998f6c', 'da4ff665-dcb9-4e93-9d20-48cdedc50fc2', 0, 1);
INSERT INTO activity (uid, category_id, name, level)
                    VALUES ('df428c9d-efa0-4226-9f47-a15bb53f822b', 5, 'Environment depending configuration parameters (secrets)', 2);
INSERT INTO activity_assessment (tenant_uid, activity_uid, status, criticality)
                    VALUES ('94839371-f311-42f7-82b1-75c1e1998f6c', 'df428c9d-efa0-4226-9f47-a15bb53f822b', 0, 1);
INSERT INTO activity (uid, category_id, name, level)
                    VALUES ('0de465a6-55a7-4343-af79-948bb5ff10ba', 5, 'Evaluation of the trust of used components', 2);
INSERT INTO activity_assessment (tenant_uid, activity_uid, status, criticality)
                    VALUES ('94839371-f311-42f7-82b1-75c1e1998f6c', '0de465a6-55a7-4343-af79-948bb5ff10ba', 0, 1);
INSERT INTO activity (uid, category_id, name, level)
                    VALUES ('83057028-0b77-4d2e-8135-40969768ae88', 5, 'Inventory of production artifacts', 2);
INSERT INTO activity_assessment (tenant_uid, activity_uid, status, criticality)
                    VALUES ('94839371-f311-42f7-82b1-75c1e1998f6c', '83057028-0b77-4d2e-8135-40969768ae88', 0, 1);
INSERT INTO activity (uid, category_id, name, level)
                    VALUES ('9cba815f-02d2-4b06-a11f-7f28580e135a', 5, 'Drift detection for deployed configuration', 3);
INSERT INTO activity_assessment (tenant_uid, activity_uid, status, criticality)
                    VALUES ('94839371-f311-42f7-82b1-75c1e1998f6c', '9cba815f-02d2-4b06-a11f-7f28580e135a', 0, 1);
INSERT INTO activity (uid, category_id, name, level)
                    VALUES ('94a96f79-8bd6-4904-97c0-994ff88f176a', 5, 'Handover of confidential parameters', 3);
INSERT INTO activity_assessment (tenant_uid, activity_uid, status, criticality)
                    VALUES ('94839371-f311-42f7-82b1-75c1e1998f6c', '94a96f79-8bd6-4904-97c0-994ff88f176a', 0, 1);
INSERT INTO activity (uid, category_id, name, level)
                    VALUES ('13e9757e-58e2-4277-bc0f-eadc674891e6', 5, 'Inventory of production dependencies', 3);
INSERT INTO activity_assessment (tenant_uid, activity_uid, status, criticality)
                    VALUES ('94839371-f311-42f7-82b1-75c1e1998f6c', '13e9757e-58e2-4277-bc0f-eadc674891e6', 0, 1);
INSERT INTO activity (uid, category_id, name, level)
                    VALUES ('85d52588-f542-4225-a338-20dc22a5508d', 5, 'Rolling update on deployment', 3);
INSERT INTO activity_assessment (tenant_uid, activity_uid, status, criticality)
                    VALUES ('94839371-f311-42f7-82b1-75c1e1998f6c', '85d52588-f542-4225-a338-20dc22a5508d', 0, 1);
INSERT INTO activity (uid, category_id, name, level)
                    VALUES ('c4204a32-2545-4424-b524-d1cc52b46abd', 5, 'Canary deployment', 4);
INSERT INTO activity_assessment (tenant_uid, activity_uid, status, criticality)
                    VALUES ('94839371-f311-42f7-82b1-75c1e1998f6c', 'c4204a32-2545-4424-b524-d1cc52b46abd', 0, 1);
INSERT INTO activity (uid, category_id, name, level)
                    VALUES ('a854b48d-83bd-4f8d-8621-a0bdd470837f', 5, 'Same artifact for environments', 4);
INSERT INTO activity_assessment (tenant_uid, activity_uid, status, criticality)
                    VALUES ('94839371-f311-42f7-82b1-75c1e1998f6c', 'a854b48d-83bd-4f8d-8621-a0bdd470837f', 0, 1);
INSERT INTO activity (uid, category_id, name, level)
                    VALUES ('a511799b-045e-4b96-9843-7d63d8c1e2ad', 5, 'Usage of feature toggles', 4);
INSERT INTO activity_assessment (tenant_uid, activity_uid, status, criticality)
                    VALUES ('94839371-f311-42f7-82b1-75c1e1998f6c', 'a511799b-045e-4b96-9843-7d63d8c1e2ad', 0, 1);
INSERT INTO activity (uid, category_id, name, level)
                    VALUES ('0cb2626b-fb0d-4a0f-9688-57f787310d97', 5, 'Blue/Green Deployment', 5);
INSERT INTO activity_assessment (tenant_uid, activity_uid, status, criticality)
                    VALUES ('94839371-f311-42f7-82b1-75c1e1998f6c', '0cb2626b-fb0d-4a0f-9688-57f787310d97', 0, 1);
INSERT INTO category (id, dimension_id, name)
                VALUES (6, 1, 'Patch Management');
INSERT INTO activity (uid, category_id, name, level)
                    VALUES ('99415139-6b50-441b-89e1-0aa59accd43d', 6, 'A patch policy is defined', 1);
INSERT INTO activity_assessment (tenant_uid, activity_uid, status, criticality)
                    VALUES ('94839371-f311-42f7-82b1-75c1e1998f6c', '99415139-6b50-441b-89e1-0aa59accd43d', 0, 1);
INSERT INTO activity (uid, category_id, name, level)
                    VALUES ('8ae0b92c-10e0-4602-ba22-7524d6aed488', 6, 'Automated PRs for patches', 1);
INSERT INTO activity_assessment (tenant_uid, activity_uid, status, criticality)
                    VALUES ('94839371-f311-42f7-82b1-75c1e1998f6c', '8ae0b92c-10e0-4602-ba22-7524d6aed488', 0, 1);
INSERT INTO activity (uid, category_id, name, level)
                    VALUES ('f2594f8f-1cd6-45f9-af29-eaf3315698eb', 6, 'Automated merge of automated PRs', 2);
INSERT INTO activity_assessment (tenant_uid, activity_uid, status, criticality)
                    VALUES ('94839371-f311-42f7-82b1-75c1e1998f6c', 'f2594f8f-1cd6-45f9-af29-eaf3315698eb', 0, 1);
INSERT INTO activity (uid, category_id, name, level)
                    VALUES ('34869eaf-f2e1-4926-b0bd-28c43402f057', 6, 'Nightly build of images (base images)', 2);
INSERT INTO activity_assessment (tenant_uid, activity_uid, status, criticality)
                    VALUES ('94839371-f311-42f7-82b1-75c1e1998f6c', '34869eaf-f2e1-4926-b0bd-28c43402f057', 0, 1);
INSERT INTO activity (uid, category_id, name, level)
                    VALUES ('16e39c8f-5336-4001-88ed-a552d2447531', 6, 'Reduction of the attack surface', 2);
INSERT INTO activity_assessment (tenant_uid, activity_uid, status, criticality)
                    VALUES ('94839371-f311-42f7-82b1-75c1e1998f6c', '16e39c8f-5336-4001-88ed-a552d2447531', 0, 1);
INSERT INTO activity (uid, category_id, name, level)
                    VALUES ('485a3383-7f2e-4dba-bb84-479377070904', 6, 'Usage of a maximum lifetime for images', 2);
INSERT INTO activity_assessment (tenant_uid, activity_uid, status, criticality)
                    VALUES ('94839371-f311-42f7-82b1-75c1e1998f6c', '485a3383-7f2e-4dba-bb84-479377070904', 0, 1);
INSERT INTO activity (uid, category_id, name, level)
                    VALUES ('08f27c26-2c6a-47fe-9458-5e88f188085d', 6, 'Automated deployment of automated PRs', 3);
INSERT INTO activity_assessment (tenant_uid, activity_uid, status, criticality)
                    VALUES ('94839371-f311-42f7-82b1-75c1e1998f6c', '08f27c26-2c6a-47fe-9458-5e88f188085d', 0, 1);
INSERT INTO activity (uid, category_id, name, level)
                    VALUES ('6b96e5a0-ce34-4ea4-a88f-469d3b84546e', 6, 'Usage of a short maximum lifetime for images', 4);
INSERT INTO activity_assessment (tenant_uid, activity_uid, status, criticality)
                    VALUES ('94839371-f311-42f7-82b1-75c1e1998f6c', '6b96e5a0-ce34-4ea4-a88f-469d3b84546e', 0, 1);
INSERT INTO dimension (id, name)
            VALUES (2, 'Culture and Organization');
INSERT INTO category (id, dimension_id, name)
                VALUES (7, 2, 'Design');
INSERT INTO activity (uid, category_id, name, level)
                    VALUES ('47419324-e263-415b-815d-e7161b6b905e', 7, 'Conduction of simple threat modeling on technical level', 1);
INSERT INTO activity_assessment (tenant_uid, activity_uid, status, criticality)
                    VALUES ('94839371-f311-42f7-82b1-75c1e1998f6c', '47419324-e263-415b-815d-e7161b6b905e', 0, 1);
INSERT INTO activity (uid, category_id, name, level)
                    VALUES ('1b9281b9-48e2-4c01-9ac6-9db9931c4885', 7, 'Information security targets are communicated', 2);
INSERT INTO activity_assessment (tenant_uid, activity_uid, status, criticality)
                    VALUES ('94839371-f311-42f7-82b1-75c1e1998f6c', '1b9281b9-48e2-4c01-9ac6-9db9931c4885', 0, 1);
INSERT INTO activity (uid, category_id, name, level)
                    VALUES ('48f97f31-931c-46eb-9b3e-e2fec0cd0426', 7, 'Conduction of simple threat modeling on business level', 3);
INSERT INTO activity_assessment (tenant_uid, activity_uid, status, criticality)
                    VALUES ('94839371-f311-42f7-82b1-75c1e1998f6c', '48f97f31-931c-46eb-9b3e-e2fec0cd0426', 0, 1);
INSERT INTO activity (uid, category_id, name, level)
                    VALUES ('bacf85b6-5bc0-405d-b5ba-a5d971467cc1', 7, 'Creation of simple abuse stories', 3);
INSERT INTO activity_assessment (tenant_uid, activity_uid, status, criticality)
                    VALUES ('94839371-f311-42f7-82b1-75c1e1998f6c', 'bacf85b6-5bc0-405d-b5ba-a5d971467cc1', 0, 1);
INSERT INTO activity (uid, category_id, name, level)
                    VALUES ('dd5ed7c1-bdbf-400f-b75f-6d3953a1a04e', 7, 'Creation of threat modeling processes and standards', 3);
INSERT INTO activity_assessment (tenant_uid, activity_uid, status, criticality)
                    VALUES ('94839371-f311-42f7-82b1-75c1e1998f6c', 'dd5ed7c1-bdbf-400f-b75f-6d3953a1a04e', 0, 1);
INSERT INTO activity (uid, category_id, name, level)
                    VALUES ('ae22dafd-bcd6-41ee-ba01-8b7fe6fc1ad9', 7, 'Conduction of advanced threat modeling', 4);
INSERT INTO activity_assessment (tenant_uid, activity_uid, status, criticality)
                    VALUES ('94839371-f311-42f7-82b1-75c1e1998f6c', 'ae22dafd-bcd6-41ee-ba01-8b7fe6fc1ad9', 0, 1);
INSERT INTO activity (uid, category_id, name, level)
                    VALUES ('0a929c3e-ab9a-4206-8761-adf84b74622e', 7, 'Creation of advanced abuse stories', 5);
INSERT INTO activity_assessment (tenant_uid, activity_uid, status, criticality)
                    VALUES ('94839371-f311-42f7-82b1-75c1e1998f6c', '0a929c3e-ab9a-4206-8761-adf84b74622e', 0, 1);
INSERT INTO category (id, dimension_id, name)
                VALUES (8, 2, 'Education and Guidance');
INSERT INTO activity (uid, category_id, name, level)
                    VALUES ('12c90cc6-3d58-4d9b-82ff-d469d2a0c298', 8, 'Ad-Hoc Security trainings for software developers', 1);
INSERT INTO activity_assessment (tenant_uid, activity_uid, status, criticality)
                    VALUES ('94839371-f311-42f7-82b1-75c1e1998f6c', '12c90cc6-3d58-4d9b-82ff-d469d2a0c298', 0, 1);
INSERT INTO activity (uid, category_id, name, level)
                    VALUES ('0b28367b-75a0-4bae-a926-3725c1bf9bb0', 8, 'Security consulting on request', 1);
INSERT INTO activity_assessment (tenant_uid, activity_uid, status, criticality)
                    VALUES ('94839371-f311-42f7-82b1-75c1e1998f6c', '0b28367b-75a0-4bae-a926-3725c1bf9bb0', 0, 1);
INSERT INTO activity (uid, category_id, name, level)
                    VALUES ('6217fe11-5ed7-4cf4-9de4-555bcfa6fe87', 8, 'Each team has a security champion', 2);
INSERT INTO activity_assessment (tenant_uid, activity_uid, status, criticality)
                    VALUES ('94839371-f311-42f7-82b1-75c1e1998f6c', '6217fe11-5ed7-4cf4-9de4-555bcfa6fe87', 0, 1);
INSERT INTO activity (uid, category_id, name, level)
                    VALUES ('9768f154-357a-4c06-af6f-d66570677c9b', 8, 'Regular security training for all', 2);
INSERT INTO activity_assessment (tenant_uid, activity_uid, status, criticality)
                    VALUES ('94839371-f311-42f7-82b1-75c1e1998f6c', '9768f154-357a-4c06-af6f-d66570677c9b', 0, 1);
INSERT INTO activity (uid, category_id, name, level)
                    VALUES ('f88d1b17-3d7d-4c3d-8139-ad44fc4942d4', 8, 'Regular security training of security champions', 2);
INSERT INTO activity_assessment (tenant_uid, activity_uid, status, criticality)
                    VALUES ('94839371-f311-42f7-82b1-75c1e1998f6c', 'f88d1b17-3d7d-4c3d-8139-ad44fc4942d4', 0, 1);
INSERT INTO activity (uid, category_id, name, level)
                    VALUES ('91b6f75b-9f4a-4d77-95a2-af7ad3222c7c', 8, 'Reward of good communication', 2);
INSERT INTO activity_assessment (tenant_uid, activity_uid, status, criticality)
                    VALUES ('94839371-f311-42f7-82b1-75c1e1998f6c', '91b6f75b-9f4a-4d77-95a2-af7ad3222c7c', 0, 1);
INSERT INTO activity (uid, category_id, name, level)
                    VALUES ('7121b0c7-6ace-4d6b-95d0-94535dbccb57', 8, 'Security code review', 2);
INSERT INTO activity_assessment (tenant_uid, activity_uid, status, criticality)
                    VALUES ('94839371-f311-42f7-82b1-75c1e1998f6c', '7121b0c7-6ace-4d6b-95d0-94535dbccb57', 0, 1);
INSERT INTO activity (uid, category_id, name, level)
                    VALUES ('bfdb576e-a416-4ec6-96fe-a078d58b2ff8', 8, 'Conduction of build-it, break-it, fix-it contests', 3);
INSERT INTO activity_assessment (tenant_uid, activity_uid, status, criticality)
                    VALUES ('94839371-f311-42f7-82b1-75c1e1998f6c', 'bfdb576e-a416-4ec6-96fe-a078d58b2ff8', 0, 1);
INSERT INTO activity (uid, category_id, name, level)
                    VALUES ('185d5a74-19dc-4422-be07-44ea35226783', 8, 'Office Hours', 3);
INSERT INTO activity_assessment (tenant_uid, activity_uid, status, criticality)
                    VALUES ('94839371-f311-42f7-82b1-75c1e1998f6c', '185d5a74-19dc-4422-be07-44ea35226783', 0, 1);
INSERT INTO activity (uid, category_id, name, level)
                    VALUES ('f7b215dc-73a4-4c61-9e49-b3a3af1c9ac3', 8, 'Security Coaching', 3);
INSERT INTO activity_assessment (tenant_uid, activity_uid, status, criticality)
                    VALUES ('94839371-f311-42f7-82b1-75c1e1998f6c', 'f7b215dc-73a4-4c61-9e49-b3a3af1c9ac3', 0, 1);
INSERT INTO activity (uid, category_id, name, level)
                    VALUES ('58c46807-fee9-448b-b6dd-8050c464ab52', 8, 'Security-Lessoned-Learned', 3);
INSERT INTO activity_assessment (tenant_uid, activity_uid, status, criticality)
                    VALUES ('94839371-f311-42f7-82b1-75c1e1998f6c', '58c46807-fee9-448b-b6dd-8050c464ab52', 0, 1);
INSERT INTO activity (uid, category_id, name, level)
                    VALUES ('535f301a-e8e8-4eda-ad77-a08b035c92de', 8, 'Simple mob hacking', 3);
INSERT INTO activity_assessment (tenant_uid, activity_uid, status, criticality)
                    VALUES ('94839371-f311-42f7-82b1-75c1e1998f6c', '535f301a-e8e8-4eda-ad77-a08b035c92de', 0, 1);
INSERT INTO activity (uid, category_id, name, level)
                    VALUES ('f994a55d-71bb-45a4-a887-0a213d72c504', 8, 'Aligning security in teams', 4);
INSERT INTO activity_assessment (tenant_uid, activity_uid, status, criticality)
                    VALUES ('94839371-f311-42f7-82b1-75c1e1998f6c', 'f994a55d-71bb-45a4-a887-0a213d72c504', 0, 1);
INSERT INTO activity (uid, category_id, name, level)
                    VALUES ('35446784-7610-40d9-af9e-d43f3173bf8c', 8, 'Conduction of collaborative team security checks', 4);
INSERT INTO activity_assessment (tenant_uid, activity_uid, status, criticality)
                    VALUES ('94839371-f311-42f7-82b1-75c1e1998f6c', '35446784-7610-40d9-af9e-d43f3173bf8c', 0, 1);
INSERT INTO activity (uid, category_id, name, level)
                    VALUES ('534f60bf-0995-4314-bb9c-f0f2bf204694', 8, 'Conduction of war games', 4);
INSERT INTO activity_assessment (tenant_uid, activity_uid, status, criticality)
                    VALUES ('94839371-f311-42f7-82b1-75c1e1998f6c', '534f60bf-0995-4314-bb9c-f0f2bf204694', 0, 1);
INSERT INTO activity (uid, category_id, name, level)
                    VALUES ('31833d56-35af-4ef3-9300-f23d27646ce7', 8, 'Regular security training for externals', 4);
INSERT INTO activity_assessment (tenant_uid, activity_uid, status, criticality)
                    VALUES ('94839371-f311-42f7-82b1-75c1e1998f6c', '31833d56-35af-4ef3-9300-f23d27646ce7', 0, 1);
INSERT INTO activity (uid, category_id, name, level)
                    VALUES ('95caef96-36ed-458c-a087-5c35d4f9dec2', 8, 'Conduction of collaborative security checks with developers and system administrators', 5);
INSERT INTO activity_assessment (tenant_uid, activity_uid, status, criticality)
                    VALUES ('94839371-f311-42f7-82b1-75c1e1998f6c', '95caef96-36ed-458c-a087-5c35d4f9dec2', 0, 1);
INSERT INTO category (id, dimension_id, name)
                VALUES (9, 2, 'Process');
INSERT INTO activity (uid, category_id, name, level)
                    VALUES ('c72da779-86cc-45b1-a339-190ce5093171', 9, 'Definition of simple BCDR practices for critical components', 1);
INSERT INTO activity_assessment (tenant_uid, activity_uid, status, criticality)
                    VALUES ('94839371-f311-42f7-82b1-75c1e1998f6c', 'c72da779-86cc-45b1-a339-190ce5093171', 0, 1);
INSERT INTO activity (uid, category_id, name, level)
                    VALUES ('72737130-472c-4984-80f8-9ab2f1c2ed5d', 9, 'Determining the protection requirement', 2);
INSERT INTO activity_assessment (tenant_uid, activity_uid, status, criticality)
                    VALUES ('94839371-f311-42f7-82b1-75c1e1998f6c', '72737130-472c-4984-80f8-9ab2f1c2ed5d', 0, 1);
INSERT INTO activity (uid, category_id, name, level)
                    VALUES ('3f63bdbc-c75f-4780-a941-e6ad42e894e1', 9, 'Approval by reviewing any new version', 3);
INSERT INTO activity_assessment (tenant_uid, activity_uid, status, criticality)
                    VALUES ('94839371-f311-42f7-82b1-75c1e1998f6c', '3f63bdbc-c75f-4780-a941-e6ad42e894e1', 0, 1);
INSERT INTO activity (uid, category_id, name, level)
                    VALUES ('b4193d32-3948-47e2-a326-3748c48019a1', 9, 'Definition of a change management process', 3);
INSERT INTO activity_assessment (tenant_uid, activity_uid, status, criticality)
                    VALUES ('94839371-f311-42f7-82b1-75c1e1998f6c', 'b4193d32-3948-47e2-a326-3748c48019a1', 0, 1);
INSERT INTO dimension (id, name)
            VALUES (3, 'Implementation');
INSERT INTO category (id, dimension_id, name)
                VALUES (10, 3, 'Application Hardening');
INSERT INTO activity (uid, category_id, name, level)
                    VALUES ('b597928e-54d6-48a5-a806-8003dcd56aab', 10, 'App. Hardening Level 1 (50%)', 1);
INSERT INTO activity_assessment (tenant_uid, activity_uid, status, criticality)
                    VALUES ('94839371-f311-42f7-82b1-75c1e1998f6c', 'b597928e-54d6-48a5-a806-8003dcd56aab', 0, 1);
INSERT INTO activity (uid, category_id, name, level)
                    VALUES ('e1f37abb-d848-4a3a-b3df-65e91a89dcb7', 10, 'Context-aware output encoding', 1);
INSERT INTO activity_assessment (tenant_uid, activity_uid, status, criticality)
                    VALUES ('94839371-f311-42f7-82b1-75c1e1998f6c', 'e1f37abb-d848-4a3a-b3df-65e91a89dcb7', 0, 1);
INSERT INTO activity (uid, category_id, name, level)
                    VALUES ('00e91a8a-3972-4692-8679-674ab8547486', 10, 'Parametrization', 1);
INSERT INTO activity_assessment (tenant_uid, activity_uid, status, criticality)
                    VALUES ('94839371-f311-42f7-82b1-75c1e1998f6c', '00e91a8a-3972-4692-8679-674ab8547486', 0, 1);
INSERT INTO activity (uid, category_id, name, level)
                    VALUES ('cf819225-30cb-4702-8e32-60225eedc33d', 10, 'App. Hardening Level 1', 2);
INSERT INTO activity_assessment (tenant_uid, activity_uid, status, criticality)
                    VALUES ('94839371-f311-42f7-82b1-75c1e1998f6c', 'cf819225-30cb-4702-8e32-60225eedc33d', 0, 1);
INSERT INTO activity (uid, category_id, name, level)
                    VALUES ('a86c1fbc-28fd-4610-89a3-a7f73acfe45f', 10, 'Containers are running as non-root', 2);
INSERT INTO activity_assessment (tenant_uid, activity_uid, status, criticality)
                    VALUES ('94839371-f311-42f7-82b1-75c1e1998f6c', 'a86c1fbc-28fd-4610-89a3-a7f73acfe45f', 0, 1);
INSERT INTO activity (uid, category_id, name, level)
                    VALUES ('03643ca2-03c2-472b-8e19-956bf02fe9b7', 10, 'App. Hardening Level 2 (75%)', 3);
INSERT INTO activity_assessment (tenant_uid, activity_uid, status, criticality)
                    VALUES ('94839371-f311-42f7-82b1-75c1e1998f6c', '03643ca2-03c2-472b-8e19-956bf02fe9b7', 0, 1);
INSERT INTO activity (uid, category_id, name, level)
                    VALUES ('29318d60-18ce-4526-80ea-f5928e49f639', 10, 'Secure headers', 3);
INSERT INTO activity_assessment (tenant_uid, activity_uid, status, criticality)
                    VALUES ('94839371-f311-42f7-82b1-75c1e1998f6c', '29318d60-18ce-4526-80ea-f5928e49f639', 0, 1);
INSERT INTO activity (uid, category_id, name, level)
                    VALUES ('ffe86caf-2fec-4630-b514-2db83983984d', 10, 'App. Hardening Level 2', 4);
INSERT INTO activity_assessment (tenant_uid, activity_uid, status, criticality)
                    VALUES ('94839371-f311-42f7-82b1-75c1e1998f6c', 'ffe86caf-2fec-4630-b514-2db83983984d', 0, 1);
INSERT INTO activity (uid, category_id, name, level)
                    VALUES ('4cae98c2-4163-44ed-bb88-3c67c569533a', 10, 'App. Hardening Level 3', 5);
INSERT INTO activity_assessment (tenant_uid, activity_uid, status, criticality)
                    VALUES ('94839371-f311-42f7-82b1-75c1e1998f6c', '4cae98c2-4163-44ed-bb88-3c67c569533a', 0, 1);
INSERT INTO category (id, dimension_id, name)
                VALUES (11, 3, 'Development and Source Control');
INSERT INTO activity (uid, category_id, name, level)
                    VALUES ('066084c6-1135-4635-9cc5-9e75c7c5459f', 11, 'Version control', 1);
INSERT INTO activity_assessment (tenant_uid, activity_uid, status, criticality)
                    VALUES ('94839371-f311-42f7-82b1-75c1e1998f6c', '066084c6-1135-4635-9cc5-9e75c7c5459f', 0, 1);
INSERT INTO activity (uid, category_id, name, level)
                    VALUES ('e7598ac4-b082-4e56-b7df-e2c6b426a5e2', 11, 'Require a PR before merging', 2);
INSERT INTO activity_assessment (tenant_uid, activity_uid, status, criticality)
                    VALUES ('94839371-f311-42f7-82b1-75c1e1998f6c', 'e7598ac4-b082-4e56-b7df-e2c6b426a5e2', 0, 1);
INSERT INTO activity (uid, category_id, name, level)
                    VALUES ('c7d99b18-c3e1-4d22-b2e3-9aa9146c0b17', 11, 'Block force pushes', 3);
INSERT INTO activity_assessment (tenant_uid, activity_uid, status, criticality)
                    VALUES ('94839371-f311-42f7-82b1-75c1e1998f6c', 'c7d99b18-c3e1-4d22-b2e3-9aa9146c0b17', 0, 1);
INSERT INTO activity (uid, category_id, name, level)
                    VALUES ('50ba2bfb-2ae3-4576-8813-a8f00d8a3220', 11, 'Block pushes containing secrets', 3);
INSERT INTO activity_assessment (tenant_uid, activity_uid, status, criticality)
                    VALUES ('94839371-f311-42f7-82b1-75c1e1998f6c', '50ba2bfb-2ae3-4576-8813-a8f00d8a3220', 0, 1);
INSERT INTO activity (uid, category_id, name, level)
                    VALUES ('ea6f69f7-54a5-4922-ac15-a77ff0c16162', 11, 'Dismiss stale PR approvals', 3);
INSERT INTO activity_assessment (tenant_uid, activity_uid, status, criticality)
                    VALUES ('94839371-f311-42f7-82b1-75c1e1998f6c', 'ea6f69f7-54a5-4922-ac15-a77ff0c16162', 0, 1);
INSERT INTO activity (uid, category_id, name, level)
                    VALUES ('ac8730a2-ccc0-465c-9550-d91edae9d5ee', 11, 'Require status checks to pass', 3);
INSERT INTO activity_assessment (tenant_uid, activity_uid, status, criticality)
                    VALUES ('94839371-f311-42f7-82b1-75c1e1998f6c', 'ac8730a2-ccc0-465c-9550-d91edae9d5ee', 0, 1);
INSERT INTO activity (uid, category_id, name, level)
                    VALUES ('363a3eea-baf9-4010-88ca-bb8186a2989d', 11, '.gitignore', 4);
INSERT INTO activity_assessment (tenant_uid, activity_uid, status, criticality)
                    VALUES ('94839371-f311-42f7-82b1-75c1e1998f6c', '363a3eea-baf9-4010-88ca-bb8186a2989d', 0, 1);
INSERT INTO activity (uid, category_id, name, level)
                    VALUES ('517b0957-4981-4ac0-b4c7-0d8d1934c474', 11, 'Local development linting & style checks performed', 5);
INSERT INTO activity_assessment (tenant_uid, activity_uid, status, criticality)
                    VALUES ('94839371-f311-42f7-82b1-75c1e1998f6c', '517b0957-4981-4ac0-b4c7-0d8d1934c474', 0, 1);
INSERT INTO category (id, dimension_id, name)
                VALUES (12, 3, 'Identity and Access Management');
INSERT INTO activity (uid, category_id, name, level)
                    VALUES ('2244983e-5279-4a6c-b594-155a5d26ebc2', 12, 'Enforce server-side authorization on every request', 1);
INSERT INTO activity_assessment (tenant_uid, activity_uid, status, criticality)
                    VALUES ('94839371-f311-42f7-82b1-75c1e1998f6c', '2244983e-5279-4a6c-b594-155a5d26ebc2', 0, 1);
INSERT INTO activity (uid, category_id, name, level)
                    VALUES ('8098e416-e1ed-4ae4-a561-83efbe76bf57', 12, 'MFA for admins', 1);
INSERT INTO activity_assessment (tenant_uid, activity_uid, status, criticality)
                    VALUES ('94839371-f311-42f7-82b1-75c1e1998f6c', '8098e416-e1ed-4ae4-a561-83efbe76bf57', 0, 1);
INSERT INTO activity (uid, category_id, name, level)
                    VALUES ('82e499d1-f463-4a4b-be90-68812a874af6', 12, 'Simple access control for systems', 1);
INSERT INTO activity_assessment (tenant_uid, activity_uid, status, criticality)
                    VALUES ('94839371-f311-42f7-82b1-75c1e1998f6c', '82e499d1-f463-4a4b-be90-68812a874af6', 0, 1);
INSERT INTO activity (uid, category_id, name, level)
                    VALUES ('7fe91f4d-1228-46e3-84ca-47b1d1cb8e1b', 12, 'Account inventory', 2);
INSERT INTO activity_assessment (tenant_uid, activity_uid, status, criticality)
                    VALUES ('94839371-f311-42f7-82b1-75c1e1998f6c', '7fe91f4d-1228-46e3-84ca-47b1d1cb8e1b', 0, 1);
INSERT INTO activity (uid, category_id, name, level)
                    VALUES ('6ffb2c07-8fca-4bc1-a219-1d1944a3bbac', 12, 'Central identity provider for human access', 2);
INSERT INTO activity_assessment (tenant_uid, activity_uid, status, criticality)
                    VALUES ('94839371-f311-42f7-82b1-75c1e1998f6c', '6ffb2c07-8fca-4bc1-a219-1d1944a3bbac', 0, 1);
INSERT INTO activity (uid, category_id, name, level)
                    VALUES ('d9dc7614-81fb-45a9-a1e0-e033755ddbed', 12, 'Least-privilege access baseline', 2);
INSERT INTO activity_assessment (tenant_uid, activity_uid, status, criticality)
                    VALUES ('94839371-f311-42f7-82b1-75c1e1998f6c', 'd9dc7614-81fb-45a9-a1e0-e033755ddbed', 0, 1);
INSERT INTO activity (uid, category_id, name, level)
                    VALUES ('598e9f13-1ac8-4a01-b85e-8fab93ee81de', 12, 'MFA', 2);
INSERT INTO activity_assessment (tenant_uid, activity_uid, status, criticality)
                    VALUES ('94839371-f311-42f7-82b1-75c1e1998f6c', '598e9f13-1ac8-4a01-b85e-8fab93ee81de', 0, 1);
INSERT INTO activity (uid, category_id, name, level)
                    VALUES ('55d43b9a-ab12-4b6f-b289-23ff0cf38565', 12, 'Automated authorization test coverage', 3);
INSERT INTO activity_assessment (tenant_uid, activity_uid, status, criticality)
                    VALUES ('94839371-f311-42f7-82b1-75c1e1998f6c', '55d43b9a-ab12-4b6f-b289-23ff0cf38565', 0, 1);
INSERT INTO activity (uid, category_id, name, level)
                    VALUES ('582ff41d-99a6-4142-83f5-16e949422e18', 12, 'Automated joiner-mover-leaver provisioning', 3);
INSERT INTO activity_assessment (tenant_uid, activity_uid, status, criticality)
                    VALUES ('94839371-f311-42f7-82b1-75c1e1998f6c', '582ff41d-99a6-4142-83f5-16e949422e18', 0, 1);
INSERT INTO activity (uid, category_id, name, level)
                    VALUES ('070bb14b-e04a-4f3d-896a-a08eba7a35f9', 12, 'Fine-Grained Access Controls for authentication and authorization', 3);
INSERT INTO activity_assessment (tenant_uid, activity_uid, status, criticality)
                    VALUES ('94839371-f311-42f7-82b1-75c1e1998f6c', '070bb14b-e04a-4f3d-896a-a08eba7a35f9', 0, 1);
INSERT INTO activity (uid, category_id, name, level)
                    VALUES ('2a2405ca-bfee-4dea-a391-dd5060cc07fa', 12, 'Use correct OAuth2/OIDC authorization flows', 3);
INSERT INTO activity_assessment (tenant_uid, activity_uid, status, criticality)
                    VALUES ('94839371-f311-42f7-82b1-75c1e1998f6c', '2a2405ca-bfee-4dea-a391-dd5060cc07fa', 0, 1);
INSERT INTO activity (uid, category_id, name, level)
                    VALUES ('d42995ac-f4e5-4fa6-b01a-83a0d35ef3b1', 12, 'Just-in-time privileged access', 4);
INSERT INTO activity_assessment (tenant_uid, activity_uid, status, criticality)
                    VALUES ('94839371-f311-42f7-82b1-75c1e1998f6c', 'd42995ac-f4e5-4fa6-b01a-83a0d35ef3b1', 0, 1);
INSERT INTO activity (uid, category_id, name, level)
                    VALUES ('7f216405-fb84-4c84-a495-6b8f4958834a', 12, 'Periodic access recertification', 4);
INSERT INTO activity_assessment (tenant_uid, activity_uid, status, criticality)
                    VALUES ('94839371-f311-42f7-82b1-75c1e1998f6c', '7f216405-fb84-4c84-a495-6b8f4958834a', 0, 1);
INSERT INTO activity (uid, category_id, name, level)
                    VALUES ('879e1f8f-61db-4af5-bb9b-07f21ac417b8', 12, 'Segregation of duties for critical actions', 4);
INSERT INTO activity_assessment (tenant_uid, activity_uid, status, criticality)
                    VALUES ('94839371-f311-42f7-82b1-75c1e1998f6c', '879e1f8f-61db-4af5-bb9b-07f21ac417b8', 0, 1);
INSERT INTO activity (uid, category_id, name, level)
                    VALUES ('9f83087c-7d97-4715-a2ff-10d3f167c3cc', 12, 'Workload and machine identity', 4);
INSERT INTO activity_assessment (tenant_uid, activity_uid, status, criticality)
                    VALUES ('94839371-f311-42f7-82b1-75c1e1998f6c', '9f83087c-7d97-4715-a2ff-10d3f167c3cc', 0, 1);
INSERT INTO activity (uid, category_id, name, level)
                    VALUES ('eba1a951-df6b-4c02-86c5-0370654aa930', 12, 'Continuous and risk-adaptive access', 5);
INSERT INTO activity_assessment (tenant_uid, activity_uid, status, criticality)
                    VALUES ('94839371-f311-42f7-82b1-75c1e1998f6c', 'eba1a951-df6b-4c02-86c5-0370654aa930', 0, 1);
INSERT INTO activity (uid, category_id, name, level)
                    VALUES ('3153c507-8e40-44c5-9957-fba236a80a5a', 12, 'Externalized policy-as-code authorization', 5);
INSERT INTO activity_assessment (tenant_uid, activity_uid, status, criticality)
                    VALUES ('94839371-f311-42f7-82b1-75c1e1998f6c', '3153c507-8e40-44c5-9957-fba236a80a5a', 0, 1);
INSERT INTO category (id, dimension_id, name)
                VALUES (13, 3, 'Infrastructure Hardening');
INSERT INTO activity (uid, category_id, name, level)
                    VALUES ('ad23be9c-5661-4f1f-81a3-5a5dc7061629', 13, 'Usage of edge encryption at transit', 1);
INSERT INTO activity_assessment (tenant_uid, activity_uid, status, criticality)
                    VALUES ('94839371-f311-42f7-82b1-75c1e1998f6c', 'ad23be9c-5661-4f1f-81a3-5a5dc7061629', 0, 1);
INSERT INTO activity (uid, category_id, name, level)
                    VALUES ('5c61fd6b-8106-4c68-ac28-a8a42f1c67dc', 13, 'Backup', 2);
INSERT INTO activity_assessment (tenant_uid, activity_uid, status, criticality)
                    VALUES ('94839371-f311-42f7-82b1-75c1e1998f6c', '5c61fd6b-8106-4c68-ac28-a8a42f1c67dc', 0, 1);
INSERT INTO activity (uid, category_id, name, level)
                    VALUES ('5992c38c-8597-4035-89db-d15820d81c3a', 13, 'Baseline Hardening of the environment', 2);
INSERT INTO activity_assessment (tenant_uid, activity_uid, status, criticality)
                    VALUES ('94839371-f311-42f7-82b1-75c1e1998f6c', '5992c38c-8597-4035-89db-d15820d81c3a', 0, 1);
INSERT INTO activity (uid, category_id, name, level)
                    VALUES ('4ce24abd-8ba6-494c-828d-4d193e28e4a1', 13, 'Isolated networks for virtual environments', 2);
INSERT INTO activity_assessment (tenant_uid, activity_uid, status, criticality)
                    VALUES ('94839371-f311-42f7-82b1-75c1e1998f6c', '4ce24abd-8ba6-494c-828d-4d193e28e4a1', 0, 1);
INSERT INTO activity (uid, category_id, name, level)
                    VALUES ('746025a6-dbfb-4087-a000-e46acab64ee1', 13, 'Usage of an security account', 2);
INSERT INTO activity_assessment (tenant_uid, activity_uid, status, criticality)
                    VALUES ('94839371-f311-42f7-82b1-75c1e1998f6c', '746025a6-dbfb-4087-a000-e46acab64ee1', 0, 1);
INSERT INTO activity (uid, category_id, name, level)
                    VALUES ('3a94d55e-fd82-4996-9eb3-20d23ff2a873', 13, 'Usage of containers', 2);
INSERT INTO activity_assessment (tenant_uid, activity_uid, status, criticality)
                    VALUES ('94839371-f311-42f7-82b1-75c1e1998f6c', '3a94d55e-fd82-4996-9eb3-20d23ff2a873', 0, 1);
INSERT INTO activity (uid, category_id, name, level)
                    VALUES ('0ff45fb8-7eef-46ed-9b3a-84c955cd7060', 13, 'Usage of encryption at rest', 2);
INSERT INTO activity_assessment (tenant_uid, activity_uid, status, criticality)
                    VALUES ('94839371-f311-42f7-82b1-75c1e1998f6c', '0ff45fb8-7eef-46ed-9b3a-84c955cd7060', 0, 1);
INSERT INTO activity (uid, category_id, name, level)
                    VALUES ('bfdacb52-1e3f-431d-ae72-d844a5e86415', 13, 'Usage of test and production environments', 2);
INSERT INTO activity_assessment (tenant_uid, activity_uid, status, criticality)
                    VALUES ('94839371-f311-42f7-82b1-75c1e1998f6c', 'bfdacb52-1e3f-431d-ae72-d844a5e86415', 0, 1);
INSERT INTO activity (uid, category_id, name, level)
                    VALUES ('760f1056-b0ee-4f22-a35b-f65446f944ca', 13, 'Virtual environments are limited', 2);
INSERT INTO activity_assessment (tenant_uid, activity_uid, status, criticality)
                    VALUES ('94839371-f311-42f7-82b1-75c1e1998f6c', '760f1056-b0ee-4f22-a35b-f65446f944ca', 0, 1);
INSERT INTO activity (uid, category_id, name, level)
                    VALUES ('6df508ef-86fc-4c22-bd9f-646c3127ce7d', 13, 'Filter outgoing traffic', 3);
INSERT INTO activity_assessment (tenant_uid, activity_uid, status, criticality)
                    VALUES ('94839371-f311-42f7-82b1-75c1e1998f6c', '6df508ef-86fc-4c22-bd9f-646c3127ce7d', 0, 1);
INSERT INTO activity (uid, category_id, name, level)
                    VALUES ('48e92bb1-fdba-40e8-b6c2-35de0d431833', 13, 'Immutable infrastructure', 3);
INSERT INTO activity_assessment (tenant_uid, activity_uid, status, criticality)
                    VALUES ('94839371-f311-42f7-82b1-75c1e1998f6c', '48e92bb1-fdba-40e8-b6c2-35de0d431833', 0, 1);
INSERT INTO activity (uid, category_id, name, level)
                    VALUES ('8b994601-575e-4ea5-b228-accb18c8e514', 13, 'Infrastructure as Code', 3);
INSERT INTO activity_assessment (tenant_uid, activity_uid, status, criticality)
                    VALUES ('94839371-f311-42f7-82b1-75c1e1998f6c', '8b994601-575e-4ea5-b228-accb18c8e514', 0, 1);
INSERT INTO activity (uid, category_id, name, level)
                    VALUES ('e5386abf-9154-4752-a1a8-c3a8900f732d', 13, 'Limitation of system events', 3);
INSERT INTO activity_assessment (tenant_uid, activity_uid, status, criticality)
                    VALUES ('94839371-f311-42f7-82b1-75c1e1998f6c', 'e5386abf-9154-4752-a1a8-c3a8900f732d', 0, 1);
INSERT INTO activity (uid, category_id, name, level)
                    VALUES ('ecb0184c-6bc9-45da-bbbb-a983797ffc93', 13, 'Usage of internal encryption at transit', 3);
INSERT INTO activity_assessment (tenant_uid, activity_uid, status, criticality)
                    VALUES ('94839371-f311-42f7-82b1-75c1e1998f6c', 'ecb0184c-6bc9-45da-bbbb-a983797ffc93', 0, 1);
INSERT INTO activity (uid, category_id, name, level)
                    VALUES ('11b3848e-e931-4146-a35d-35409ada24ee', 13, 'Usage of security by default for components', 3);
INSERT INTO activity_assessment (tenant_uid, activity_uid, status, criticality)
                    VALUES ('94839371-f311-42f7-82b1-75c1e1998f6c', '11b3848e-e931-4146-a35d-35409ada24ee', 0, 1);
INSERT INTO activity (uid, category_id, name, level)
                    VALUES ('f0e01814-3b88-4bd0-a3a9-f91db001d20b', 13, 'WAF baseline', 3);
INSERT INTO activity_assessment (tenant_uid, activity_uid, status, criticality)
                    VALUES ('94839371-f311-42f7-82b1-75c1e1998f6c', 'f0e01814-3b88-4bd0-a3a9-f91db001d20b', 0, 1);
INSERT INTO activity (uid, category_id, name, level)
                    VALUES ('dcf9601b-b4f2-4e25-9143-e39af75f7c33', 13, 'Hardening of the Environment', 4);
INSERT INTO activity_assessment (tenant_uid, activity_uid, status, criticality)
                    VALUES ('94839371-f311-42f7-82b1-75c1e1998f6c', 'dcf9601b-b4f2-4e25-9143-e39af75f7c33', 0, 1);
INSERT INTO activity (uid, category_id, name, level)
                    VALUES ('e14de741-94b3-447c-8b07-eea947d82e61', 13, 'Production near environments are used by developers', 4);
INSERT INTO activity_assessment (tenant_uid, activity_uid, status, criticality)
                    VALUES ('94839371-f311-42f7-82b1-75c1e1998f6c', 'e14de741-94b3-447c-8b07-eea947d82e61', 0, 1);
INSERT INTO activity (uid, category_id, name, level)
                    VALUES ('f8e80f18-2503-4e3e-b3bc-7f67bb28defe', 13, 'Usage of a chaos technology', 4);
INSERT INTO activity_assessment (tenant_uid, activity_uid, status, criticality)
                    VALUES ('94839371-f311-42f7-82b1-75c1e1998f6c', 'f8e80f18-2503-4e3e-b3bc-7f67bb28defe', 0, 1);
INSERT INTO activity (uid, category_id, name, level)
                    VALUES ('f0e01814-3b88-4bd0-a3a9-f91db001d20b-medium', 13, 'WAF medium', 4);
INSERT INTO activity_assessment (tenant_uid, activity_uid, status, criticality)
                    VALUES ('94839371-f311-42f7-82b1-75c1e1998f6c', 'f0e01814-3b88-4bd0-a3a9-f91db001d20b-medium', 0, 1);
INSERT INTO activity (uid, category_id, name, level)
                    VALUES ('f0e01814-3b88-4bd0-a3a9-f91db001d20b-advanced', 13, 'WAF Advanced', 5);
INSERT INTO activity_assessment (tenant_uid, activity_uid, status, criticality)
                    VALUES ('94839371-f311-42f7-82b1-75c1e1998f6c', 'f0e01814-3b88-4bd0-a3a9-f91db001d20b-advanced', 0, 1);
INSERT INTO dimension (id, name)
            VALUES (4, 'Information Gathering');
INSERT INTO category (id, dimension_id, name)
                VALUES (14, 4, 'Logging');
INSERT INTO activity (uid, category_id, name, level)
                    VALUES ('4eced38a-7904-4c45-adb0-50b663065540', 14, 'Centralized system logging', 1);
INSERT INTO activity_assessment (tenant_uid, activity_uid, status, criticality)
                    VALUES ('94839371-f311-42f7-82b1-75c1e1998f6c', '4eced38a-7904-4c45-adb0-50b663065540', 0, 1);
INSERT INTO activity (uid, category_id, name, level)
                    VALUES ('fe875e17-ae4a-45f8-a359-244aa4fcbc04', 14, 'Centralized application logging', 2);
INSERT INTO activity_assessment (tenant_uid, activity_uid, status, criticality)
                    VALUES ('94839371-f311-42f7-82b1-75c1e1998f6c', 'fe875e17-ae4a-45f8-a359-244aa4fcbc04', 0, 1);
INSERT INTO activity (uid, category_id, name, level)
                    VALUES ('ccfdd0a8-991e-4269-ad77-c0a54ca655cb', 14, 'Logging of security events', 2);
INSERT INTO activity_assessment (tenant_uid, activity_uid, status, criticality)
                    VALUES ('94839371-f311-42f7-82b1-75c1e1998f6c', 'ccfdd0a8-991e-4269-ad77-c0a54ca655cb', 0, 1);
INSERT INTO activity (uid, category_id, name, level)
                    VALUES ('b217c8bb-5d61-4b41-a675-1083993f83b1', 14, 'Analyze logs', 3);
INSERT INTO activity_assessment (tenant_uid, activity_uid, status, criticality)
                    VALUES ('94839371-f311-42f7-82b1-75c1e1998f6c', 'b217c8bb-5d61-4b41-a675-1083993f83b1', 0, 1);
INSERT INTO activity (uid, category_id, name, level)
                    VALUES ('053ca80e-c2e7-4ec6-8a6d-2879187df357', 14, 'Logging of AI interactions', 3);
INSERT INTO activity_assessment (tenant_uid, activity_uid, status, criticality)
                    VALUES ('94839371-f311-42f7-82b1-75c1e1998f6c', '053ca80e-c2e7-4ec6-8a6d-2879187df357', 0, 1);
INSERT INTO activity (uid, category_id, name, level)
                    VALUES ('7c735089-6a83-419f-8b27-c1e676cedea1', 14, 'Visualized logging', 3);
INSERT INTO activity_assessment (tenant_uid, activity_uid, status, criticality)
                    VALUES ('94839371-f311-42f7-82b1-75c1e1998f6c', '7c735089-6a83-419f-8b27-c1e676cedea1', 0, 1);
INSERT INTO activity (uid, category_id, name, level)
                    VALUES ('ccf4561d-253f-4762-adcb-bc4622fd6fc5', 14, 'Correlation of security events', 5);
INSERT INTO activity_assessment (tenant_uid, activity_uid, status, criticality)
                    VALUES ('94839371-f311-42f7-82b1-75c1e1998f6c', 'ccf4561d-253f-4762-adcb-bc4622fd6fc5', 0, 1);
INSERT INTO activity (uid, category_id, name, level)
                    VALUES ('613a73dc-4f60-49db-a6ce-4fb7bf8519f9', 14, 'PII logging concept', 5);
INSERT INTO activity_assessment (tenant_uid, activity_uid, status, criticality)
                    VALUES ('94839371-f311-42f7-82b1-75c1e1998f6c', '613a73dc-4f60-49db-a6ce-4fb7bf8519f9', 0, 1);
INSERT INTO category (id, dimension_id, name)
                VALUES (15, 4, 'Monitoring');
INSERT INTO activity (uid, category_id, name, level)
                    VALUES ('e9a6d403-a467-445e-b98a-74f0c29da0b1', 15, 'Simple application metrics', 1);
INSERT INTO activity_assessment (tenant_uid, activity_uid, status, criticality)
                    VALUES ('94839371-f311-42f7-82b1-75c1e1998f6c', 'e9a6d403-a467-445e-b98a-74f0c29da0b1', 0, 1);
INSERT INTO activity (uid, category_id, name, level)
                    VALUES ('f08a3219-6941-43ec-8762-4aff739f4664', 15, 'Simple budget metrics', 1);
INSERT INTO activity_assessment (tenant_uid, activity_uid, status, criticality)
                    VALUES ('94839371-f311-42f7-82b1-75c1e1998f6c', 'f08a3219-6941-43ec-8762-4aff739f4664', 0, 1);
INSERT INTO activity (uid, category_id, name, level)
                    VALUES ('3d1f4c3b-f713-46d9-933a-54a014a26c03', 15, 'Simple system metrics', 1);
INSERT INTO activity_assessment (tenant_uid, activity_uid, status, criticality)
                    VALUES ('94839371-f311-42f7-82b1-75c1e1998f6c', '3d1f4c3b-f713-46d9-933a-54a014a26c03', 0, 1);
INSERT INTO activity (uid, category_id, name, level)
                    VALUES ('8a442d8e-0eb1-4793-a513-571aef982edd', 15, 'Alerting', 2);
INSERT INTO activity_assessment (tenant_uid, activity_uid, status, criticality)
                    VALUES ('94839371-f311-42f7-82b1-75c1e1998f6c', '8a442d8e-0eb1-4793-a513-571aef982edd', 0, 1);
INSERT INTO activity (uid, category_id, name, level)
                    VALUES ('10e23a8c-22ff-4487-a706-87ccc9d0798e', 15, 'Monitoring of costs', 2);
INSERT INTO activity_assessment (tenant_uid, activity_uid, status, criticality)
                    VALUES ('94839371-f311-42f7-82b1-75c1e1998f6c', '10e23a8c-22ff-4487-a706-87ccc9d0798e', 0, 1);
INSERT INTO activity (uid, category_id, name, level)
                    VALUES ('ded39bcf-4eaa-4c5f-9c94-09acde0a4734', 15, 'Visualized metrics', 2);
INSERT INTO activity_assessment (tenant_uid, activity_uid, status, criticality)
                    VALUES ('94839371-f311-42f7-82b1-75c1e1998f6c', 'ded39bcf-4eaa-4c5f-9c94-09acde0a4734', 0, 1);
INSERT INTO activity (uid, category_id, name, level)
                    VALUES ('ed715b38-c34b-40cd-83fd-ce807f306fc1', 15, 'Advanced availability and stability metrics', 3);
INSERT INTO activity_assessment (tenant_uid, activity_uid, status, criticality)
                    VALUES ('94839371-f311-42f7-82b1-75c1e1998f6c', 'ed715b38-c34b-40cd-83fd-ce807f306fc1', 0, 1);
INSERT INTO activity (uid, category_id, name, level)
                    VALUES ('1cd5e4b8-be36-4726-adc7-d8f843f47ac8', 15, 'Audit of system events', 3);
INSERT INTO activity_assessment (tenant_uid, activity_uid, status, criticality)
                    VALUES ('94839371-f311-42f7-82b1-75c1e1998f6c', '1cd5e4b8-be36-4726-adc7-d8f843f47ac8', 0, 1);
INSERT INTO activity (uid, category_id, name, level)
                    VALUES ('7f36b9ba-bc05-4fd6-9a2a-73344c249722', 15, 'Deactivation of unused metrics', 3);
INSERT INTO activity_assessment (tenant_uid, activity_uid, status, criticality)
                    VALUES ('94839371-f311-42f7-82b1-75c1e1998f6c', '7f36b9ba-bc05-4fd6-9a2a-73344c249722', 0, 1);
INSERT INTO activity (uid, category_id, name, level)
                    VALUES ('42170a71-d4c8-47af-bd71-bf36875fd05b', 15, 'Grouping of metrics', 3);
INSERT INTO activity_assessment (tenant_uid, activity_uid, status, criticality)
                    VALUES ('94839371-f311-42f7-82b1-75c1e1998f6c', '42170a71-d4c8-47af-bd71-bf36875fd05b', 0, 1);
INSERT INTO activity (uid, category_id, name, level)
                    VALUES ('d6f06ae8-401a-4f44-85df-1079247fa030', 15, 'Targeted alerting', 3);
INSERT INTO activity_assessment (tenant_uid, activity_uid, status, criticality)
                    VALUES ('94839371-f311-42f7-82b1-75c1e1998f6c', 'd6f06ae8-401a-4f44-85df-1079247fa030', 0, 1);
INSERT INTO activity (uid, category_id, name, level)
                    VALUES ('d03bc410-74a7-4e92-82cb-d01a020cb6bf', 15, 'Advanced app. metrics', 4);
INSERT INTO activity_assessment (tenant_uid, activity_uid, status, criticality)
                    VALUES ('94839371-f311-42f7-82b1-75c1e1998f6c', 'd03bc410-74a7-4e92-82cb-d01a020cb6bf', 0, 1);
INSERT INTO activity (uid, category_id, name, level)
                    VALUES ('d0d681e7-d6de-4829-ac64-a9eb2546aa0d', 15, 'Coverage and control metrics', 4);
INSERT INTO activity_assessment (tenant_uid, activity_uid, status, criticality)
                    VALUES ('94839371-f311-42f7-82b1-75c1e1998f6c', 'd0d681e7-d6de-4829-ac64-a9eb2546aa0d', 0, 1);
INSERT INTO activity (uid, category_id, name, level)
                    VALUES ('e808028c-351c-42f1-bcd9-fba738d1fc55', 15, 'Defense metrics', 4);
INSERT INTO activity_assessment (tenant_uid, activity_uid, status, criticality)
                    VALUES ('94839371-f311-42f7-82b1-75c1e1998f6c', 'e808028c-351c-42f1-bcd9-fba738d1fc55', 0, 1);
INSERT INTO activity (uid, category_id, name, level)
                    VALUES ('8746647c-638c-473f-8e17-82c068e4c311', 15, 'Screens with metric visualization', 4);
INSERT INTO activity_assessment (tenant_uid, activity_uid, status, criticality)
                    VALUES ('94839371-f311-42f7-82b1-75c1e1998f6c', '8746647c-638c-473f-8e17-82c068e4c311', 0, 1);
INSERT INTO activity (uid, category_id, name, level)
                    VALUES ('71699daf-b2a4-466b-a0b2-89f7dbb18506', 15, 'Metrics are combined with tests', 5);
INSERT INTO activity_assessment (tenant_uid, activity_uid, status, criticality)
                    VALUES ('94839371-f311-42f7-82b1-75c1e1998f6c', '71699daf-b2a4-466b-a0b2-89f7dbb18506', 0, 1);
INSERT INTO category (id, dimension_id, name)
                VALUES (16, 4, 'Test KPI');
INSERT INTO activity (uid, category_id, name, level)
                    VALUES ('bc548cba-cb82-4f76-bd4b-325d9d256279', 16, 'Number of vulnerabilities/severity', 2);
INSERT INTO activity_assessment (tenant_uid, activity_uid, status, criticality)
                    VALUES ('94839371-f311-42f7-82b1-75c1e1998f6c', 'bc548cba-cb82-4f76-bd4b-325d9d256279', 0, 1);
INSERT INTO activity (uid, category_id, name, level)
                    VALUES ('0ec92899-a5cb-4649-984b-2fb1d6c784ad', 16, 'Number of vulnerabilities/severity/layer', 2);
INSERT INTO activity_assessment (tenant_uid, activity_uid, status, criticality)
                    VALUES ('94839371-f311-42f7-82b1-75c1e1998f6c', '0ec92899-a5cb-4649-984b-2fb1d6c784ad', 0, 1);
INSERT INTO activity (uid, category_id, name, level)
                    VALUES ('86d490b9-d798-4a5b-a011-ab9688014c46', 16, 'Patching mean time to resolution via PR', 2);
INSERT INTO activity_assessment (tenant_uid, activity_uid, status, criticality)
                    VALUES ('94839371-f311-42f7-82b1-75c1e1998f6c', '86d490b9-d798-4a5b-a011-ab9688014c46', 0, 1);
INSERT INTO activity (uid, category_id, name, level)
                    VALUES ('cf0d600e-114d-4887-9059-d81c53805f0d', 16, 'Fix rate per repo/product', 3);
INSERT INTO activity_assessment (tenant_uid, activity_uid, status, criticality)
                    VALUES ('94839371-f311-42f7-82b1-75c1e1998f6c', 'cf0d600e-114d-4887-9059-d81c53805f0d', 0, 1);
INSERT INTO activity (uid, category_id, name, level)
                    VALUES ('c922981b-65ed-40f3-a947-96fee9a0125f', 16, 'Generation of response statistics', 3);
INSERT INTO activity_assessment (tenant_uid, activity_uid, status, criticality)
                    VALUES ('94839371-f311-42f7-82b1-75c1e1998f6c', 'c922981b-65ed-40f3-a947-96fee9a0125f', 0, 1);
INSERT INTO activity (uid, category_id, name, level)
                    VALUES ('51f3fce5-b5c8-4683-8c41-e785fe4f3b5f', 16, 'SLA per criticality', 3);
INSERT INTO activity_assessment (tenant_uid, activity_uid, status, criticality)
                    VALUES ('94839371-f311-42f7-82b1-75c1e1998f6c', '51f3fce5-b5c8-4683-8c41-e785fe4f3b5f', 0, 1);
INSERT INTO activity (uid, category_id, name, level)
                    VALUES ('77ffc53e-9f3d-41f4-92d3-02f04f9b6b0f', 16, 'Patching mean time to resolution via production', 4);
INSERT INTO activity_assessment (tenant_uid, activity_uid, status, criticality)
                    VALUES ('94839371-f311-42f7-82b1-75c1e1998f6c', '77ffc53e-9f3d-41f4-92d3-02f04f9b6b0f', 0, 1);
INSERT INTO dimension (id, name)
            VALUES (5, 'Test and Verification');
INSERT INTO category (id, dimension_id, name)
                VALUES (17, 5, 'Application tests');
INSERT INTO activity (uid, category_id, name, level)
                    VALUES ('eb2c7f9d-d0bd-4253-a2ba-cff2ace4a075', 17, 'Security unit tests for important components', 2);
INSERT INTO activity_assessment (tenant_uid, activity_uid, status, criticality)
                    VALUES ('94839371-f311-42f7-82b1-75c1e1998f6c', 'eb2c7f9d-d0bd-4253-a2ba-cff2ace4a075', 0, 1);
INSERT INTO activity (uid, category_id, name, level)
                    VALUES ('f57d55f2-dc05-4b34-9d1f-f8ce5bfb0715', 17, 'Security integration tests for important components', 3);
INSERT INTO activity_assessment (tenant_uid, activity_uid, status, criticality)
                    VALUES ('94839371-f311-42f7-82b1-75c1e1998f6c', 'f57d55f2-dc05-4b34-9d1f-f8ce5bfb0715', 0, 1);
INSERT INTO activity (uid, category_id, name, level)
                    VALUES ('73aaae0b-5d68-4953-9fa4-fd25bf665f2a', 17, 'Smoke Test', 4);
INSERT INTO activity_assessment (tenant_uid, activity_uid, status, criticality)
                    VALUES ('94839371-f311-42f7-82b1-75c1e1998f6c', '73aaae0b-5d68-4953-9fa4-fd25bf665f2a', 0, 1);
INSERT INTO activity (uid, category_id, name, level)
                    VALUES ('67667c97-c33e-4306-a4e5-e7b1d8e10c5a', 17, 'High coverage of security related module and integration tests', 5);
INSERT INTO activity_assessment (tenant_uid, activity_uid, status, criticality)
                    VALUES ('94839371-f311-42f7-82b1-75c1e1998f6c', '67667c97-c33e-4306-a4e5-e7b1d8e10c5a', 0, 1);
INSERT INTO category (id, dimension_id, name)
                VALUES (18, 5, 'Consolidation');
INSERT INTO activity (uid, category_id, name, level)
                    VALUES ('c1acc8af-312e-4503-a817-a26220c993a0', 18, 'Simple false positive treatment', 1);
INSERT INTO activity_assessment (tenant_uid, activity_uid, status, criticality)
                    VALUES ('94839371-f311-42f7-82b1-75c1e1998f6c', 'c1acc8af-312e-4503-a817-a26220c993a0', 0, 1);
INSERT INTO activity (uid, category_id, name, level)
                    VALUES ('44f2c8a9-4aaa-4c72-942d-63f78b89f385', 18, 'Treatment of defects with high or critical severity', 1);
INSERT INTO activity_assessment (tenant_uid, activity_uid, status, criticality)
                    VALUES ('94839371-f311-42f7-82b1-75c1e1998f6c', '44f2c8a9-4aaa-4c72-942d-63f78b89f385', 0, 1);
INSERT INTO activity (uid, category_id, name, level)
                    VALUES ('8f2b4d5a-3c1e-4b7a-9d8f-2e6c4a1b5d7f', 18, 'Artifact-based false positive treatment', 2);
INSERT INTO activity_assessment (tenant_uid, activity_uid, status, criticality)
                    VALUES ('94839371-f311-42f7-82b1-75c1e1998f6c', '8f2b4d5a-3c1e-4b7a-9d8f-2e6c4a1b5d7f', 0, 1);
INSERT INTO activity (uid, category_id, name, level)
                    VALUES ('55f4c916-3a34-474d-ad96-9a9f7a4f6a83', 18, 'Simple visualization of defects', 2);
INSERT INTO activity_assessment (tenant_uid, activity_uid, status, criticality)
                    VALUES ('94839371-f311-42f7-82b1-75c1e1998f6c', '55f4c916-3a34-474d-ad96-9a9f7a4f6a83', 0, 1);
INSERT INTO activity (uid, category_id, name, level)
                    VALUES ('0c10a7f7-f78f-49f2-943d-19fdef248fed', 18, 'Fix based on accessibility', 3);
INSERT INTO activity_assessment (tenant_uid, activity_uid, status, criticality)
                    VALUES ('94839371-f311-42f7-82b1-75c1e1998f6c', '0c10a7f7-f78f-49f2-943d-19fdef248fed', 0, 1);
INSERT INTO activity (uid, category_id, name, level)
                    VALUES ('9e3a7c2f-1b4d-4e8a-a5c6-7f2b9d1e3a8c', 18, 'Global false positive treatment', 3);
INSERT INTO activity_assessment (tenant_uid, activity_uid, status, criticality)
                    VALUES ('94839371-f311-42f7-82b1-75c1e1998f6c', '9e3a7c2f-1b4d-4e8a-a5c6-7f2b9d1e3a8c', 0, 1);
INSERT INTO activity (uid, category_id, name, level)
                    VALUES ('aaffa73f-59f6-4267-b0ab-732f3d13e90d', 18, 'Integration in development process', 3);
INSERT INTO activity_assessment (tenant_uid, activity_uid, status, criticality)
                    VALUES ('94839371-f311-42f7-82b1-75c1e1998f6c', 'aaffa73f-59f6-4267-b0ab-732f3d13e90d', 0, 1);
INSERT INTO activity (uid, category_id, name, level)
                    VALUES ('ce970c9b-da94-41cf-bd78-8c15357b7e8e', 18, 'Integration of vulnerability issues into the development process', 3);
INSERT INTO activity_assessment (tenant_uid, activity_uid, status, criticality)
                    VALUES ('94839371-f311-42f7-82b1-75c1e1998f6c', 'ce970c9b-da94-41cf-bd78-8c15357b7e8e', 0, 1);
INSERT INTO activity (uid, category_id, name, level)
                    VALUES ('2b7cc923-bdaf-43e3-8fb4-a995b7783969', 18, 'Treatment of defects per protection requirement', 3);
INSERT INTO activity_assessment (tenant_uid, activity_uid, status, criticality)
                    VALUES ('94839371-f311-42f7-82b1-75c1e1998f6c', '2b7cc923-bdaf-43e3-8fb4-a995b7783969', 0, 1);
INSERT INTO activity (uid, category_id, name, level)
                    VALUES ('9cac3341-fe83-4079-bef2-bfc4279eb594', 18, 'Treatment of defects with medium severity', 3);
INSERT INTO activity_assessment (tenant_uid, activity_uid, status, criticality)
                    VALUES ('94839371-f311-42f7-82b1-75c1e1998f6c', '9cac3341-fe83-4079-bef2-bfc4279eb594', 0, 1);
INSERT INTO activity (uid, category_id, name, level)
                    VALUES ('85ba5623-84be-4219-8892-808837be582d', 18, 'Usage of a vulnerability management system', 3);
INSERT INTO activity_assessment (tenant_uid, activity_uid, status, criticality)
                    VALUES ('94839371-f311-42f7-82b1-75c1e1998f6c', '85ba5623-84be-4219-8892-808837be582d', 0, 1);
INSERT INTO activity (uid, category_id, name, level)
                    VALUES ('7a82020c-94d1-471c-bbd3-5f7fe7df4876', 18, 'Advanced visualization of defects', 4);
INSERT INTO activity_assessment (tenant_uid, activity_uid, status, criticality)
                    VALUES ('94839371-f311-42f7-82b1-75c1e1998f6c', '7a82020c-94d1-471c-bbd3-5f7fe7df4876', 0, 1);
INSERT INTO activity (uid, category_id, name, level)
                    VALUES ('27337442-e4b1-4e87-8dc9-ce86fbb79a39', 18, 'Reproducible defect tickets', 4);
INSERT INTO activity_assessment (tenant_uid, activity_uid, status, criticality)
                    VALUES ('94839371-f311-42f7-82b1-75c1e1998f6c', '27337442-e4b1-4e87-8dc9-ce86fbb79a39', 0, 1);
INSERT INTO activity (uid, category_id, name, level)
                    VALUES ('b2f77606-3e6c-41e9-b72d-7c0b1d3d581d', 18, 'Treatment of all defects', 5);
INSERT INTO activity_assessment (tenant_uid, activity_uid, status, criticality)
                    VALUES ('94839371-f311-42f7-82b1-75c1e1998f6c', 'b2f77606-3e6c-41e9-b72d-7c0b1d3d581d', 0, 1);
INSERT INTO category (id, dimension_id, name)
                VALUES (19, 5, 'Dynamic depth for applications');
INSERT INTO activity (uid, category_id, name, level)
                    VALUES ('9711f871-f79d-4573-8d4f-d2c98fd0d18e', 19, 'Coverage of client side dynamic components', 2);
INSERT INTO activity_assessment (tenant_uid, activity_uid, status, criticality)
                    VALUES ('94839371-f311-42f7-82b1-75c1e1998f6c', '9711f871-f79d-4573-8d4f-d2c98fd0d18e', 0, 1);
INSERT INTO activity (uid, category_id, name, level)
                    VALUES ('07796811-37f9-467c-9ff2-48f346e77ff3', 19, 'Simple Scan', 2);
INSERT INTO activity_assessment (tenant_uid, activity_uid, status, criticality)
                    VALUES ('94839371-f311-42f7-82b1-75c1e1998f6c', '07796811-37f9-467c-9ff2-48f346e77ff3', 0, 1);
INSERT INTO activity (uid, category_id, name, level)
                    VALUES ('65a2d7d9-5441-46bf-a4e3-f76919857750', 19, 'Usage of different roles', 2);
INSERT INTO activity_assessment (tenant_uid, activity_uid, status, criticality)
                    VALUES ('94839371-f311-42f7-82b1-75c1e1998f6c', '65a2d7d9-5441-46bf-a4e3-f76919857750', 0, 1);
INSERT INTO activity (uid, category_id, name, level)
                    VALUES ('6a9cb303-0f98-48a8-bdcd-56d41c0012b8', 19, 'Coverage of hidden endpoints', 3);
INSERT INTO activity_assessment (tenant_uid, activity_uid, status, criticality)
                    VALUES ('94839371-f311-42f7-82b1-75c1e1998f6c', '6a9cb303-0f98-48a8-bdcd-56d41c0012b8', 0, 1);
INSERT INTO activity (uid, category_id, name, level)
                    VALUES ('5e0ff85b-ec89-4ef0-96b1-5695fa0025dc', 19, 'Coverage of more input vectors', 3);
INSERT INTO activity_assessment (tenant_uid, activity_uid, status, criticality)
                    VALUES ('94839371-f311-42f7-82b1-75c1e1998f6c', '5e0ff85b-ec89-4ef0-96b1-5695fa0025dc', 0, 1);
INSERT INTO activity (uid, category_id, name, level)
                    VALUES ('845f06ec-148c-4c67-9755-7041911dcca5', 19, 'Coverage of sequential operations', 3);
INSERT INTO activity_assessment (tenant_uid, activity_uid, status, criticality)
                    VALUES ('94839371-f311-42f7-82b1-75c1e1998f6c', '845f06ec-148c-4c67-9755-7041911dcca5', 0, 1);
INSERT INTO activity (uid, category_id, name, level)
                    VALUES ('5b5a1eb2-113f-41fb-a3d6-06af4fdc9cea', 19, 'Usage of multiple scanners', 4);
INSERT INTO activity_assessment (tenant_uid, activity_uid, status, criticality)
                    VALUES ('94839371-f311-42f7-82b1-75c1e1998f6c', '5b5a1eb2-113f-41fb-a3d6-06af4fdc9cea', 0, 1);
INSERT INTO activity (uid, category_id, name, level)
                    VALUES ('d0ba0be5-c573-405f-b905-b7a8f87a9cc7', 19, 'Coverage analysis', 5);
INSERT INTO activity_assessment (tenant_uid, activity_uid, status, criticality)
                    VALUES ('94839371-f311-42f7-82b1-75c1e1998f6c', 'd0ba0be5-c573-405f-b905-b7a8f87a9cc7', 0, 1);
INSERT INTO activity (uid, category_id, name, level)
                    VALUES ('22aab0ef-76ce-4b8c-979c-3699784330db', 19, 'Coverage of service to service communication', 5);
INSERT INTO activity_assessment (tenant_uid, activity_uid, status, criticality)
                    VALUES ('94839371-f311-42f7-82b1-75c1e1998f6c', '22aab0ef-76ce-4b8c-979c-3699784330db', 0, 1);
INSERT INTO category (id, dimension_id, name)
                VALUES (20, 5, 'Dynamic depth for infrastructure');
INSERT INTO activity (uid, category_id, name, level)
                    VALUES ('a6c4cefb-a0b7-4787-8cc7-a0f96b4b00d8', 20, 'Test for exposed services', 2);
INSERT INTO activity_assessment (tenant_uid, activity_uid, status, criticality)
                    VALUES ('94839371-f311-42f7-82b1-75c1e1998f6c', 'a6c4cefb-a0b7-4787-8cc7-a0f96b4b00d8', 0, 1);
INSERT INTO activity (uid, category_id, name, level)
                    VALUES ('6d2c3ac6-8afc-4af6-a5e9-6188341aca01', 20, 'Test network segmentation', 2);
INSERT INTO activity_assessment (tenant_uid, activity_uid, status, criticality)
                    VALUES ('94839371-f311-42f7-82b1-75c1e1998f6c', '6d2c3ac6-8afc-4af6-a5e9-6188341aca01', 0, 1);
INSERT INTO activity (uid, category_id, name, level)
                    VALUES ('7bb70764-9392-4462-935d-e55b2e148199', 20, 'Test of the configuration of cloud environments', 2);
INSERT INTO activity_assessment (tenant_uid, activity_uid, status, criticality)
                    VALUES ('94839371-f311-42f7-82b1-75c1e1998f6c', '7bb70764-9392-4462-935d-e55b2e148199', 0, 1);
INSERT INTO activity (uid, category_id, name, level)
                    VALUES ('dccf1949-b9a8-4ce8-b992-6a4a7f3a623a', 20, 'Test for unauthorized installation', 3);
INSERT INTO activity_assessment (tenant_uid, activity_uid, status, criticality)
                    VALUES ('94839371-f311-42f7-82b1-75c1e1998f6c', 'dccf1949-b9a8-4ce8-b992-6a4a7f3a623a', 0, 1);
INSERT INTO activity (uid, category_id, name, level)
                    VALUES ('61e10f9c-e126-4ffa-af12-fdbe0d0a831f', 20, 'Weak password test', 3);
INSERT INTO activity_assessment (tenant_uid, activity_uid, status, criticality)
                    VALUES ('94839371-f311-42f7-82b1-75c1e1998f6c', '61e10f9c-e126-4ffa-af12-fdbe0d0a831f', 0, 1);
INSERT INTO activity (uid, category_id, name, level)
                    VALUES ('ab5725aa-4d53-47b9-96df-c14b3fa93bcd', 20, 'Load tests', 4);
INSERT INTO activity_assessment (tenant_uid, activity_uid, status, criticality)
                    VALUES ('94839371-f311-42f7-82b1-75c1e1998f6c', 'ab5725aa-4d53-47b9-96df-c14b3fa93bcd', 0, 1);
INSERT INTO activity (uid, category_id, name, level)
                    VALUES ('6532c1fe-9d23-4228-8722-558ddabca7d4', 20, 'Test for unused Resources', 5);
INSERT INTO activity_assessment (tenant_uid, activity_uid, status, criticality)
                    VALUES ('94839371-f311-42f7-82b1-75c1e1998f6c', '6532c1fe-9d23-4228-8722-558ddabca7d4', 0, 1);
INSERT INTO category (id, dimension_id, name)
                VALUES (21, 5, 'Static depth for applications');
INSERT INTO activity (uid, category_id, name, level)
                    VALUES ('f2f0f274-c1a0-4501-92fe-7fc4452bc8ad', 21, 'Exploit likelihood estimation', 2);
INSERT INTO activity_assessment (tenant_uid, activity_uid, status, criticality)
                    VALUES ('94839371-f311-42f7-82b1-75c1e1998f6c', 'f2f0f274-c1a0-4501-92fe-7fc4452bc8ad', 0, 1);
INSERT INTO activity (uid, category_id, name, level)
                    VALUES ('d918cd44-a972-43e9-a974-eff3f4a5dcfe', 21, 'Software Composition Analysis (server side)', 2);
INSERT INTO activity_assessment (tenant_uid, activity_uid, status, criticality)
                    VALUES ('94839371-f311-42f7-82b1-75c1e1998f6c', 'd918cd44-a972-43e9-a974-eff3f4a5dcfe', 0, 1);
INSERT INTO activity (uid, category_id, name, level)
                    VALUES ('13af1227-3dd1-4d4f-a9e9-53deb793c18f', 21, 'Test for Time to Patch', 2);
INSERT INTO activity_assessment (tenant_uid, activity_uid, status, criticality)
                    VALUES ('94839371-f311-42f7-82b1-75c1e1998f6c', '13af1227-3dd1-4d4f-a9e9-53deb793c18f', 0, 1);
INSERT INTO activity (uid, category_id, name, level)
                    VALUES ('87b54313-fafd-4860-930f-5ef132b3e4ad', 21, 'Test libyear', 2);
INSERT INTO activity_assessment (tenant_uid, activity_uid, status, criticality)
                    VALUES ('94839371-f311-42f7-82b1-75c1e1998f6c', '87b54313-fafd-4860-930f-5ef132b3e4ad', 0, 1);
INSERT INTO activity (uid, category_id, name, level)
                    VALUES ('017d9e26-42b5-49a4-b945-9f59b308fb99', 21, 'API design validation', 3);
INSERT INTO activity_assessment (tenant_uid, activity_uid, status, criticality)
                    VALUES ('94839371-f311-42f7-82b1-75c1e1998f6c', '017d9e26-42b5-49a4-b945-9f59b308fb99', 0, 1);
INSERT INTO activity (uid, category_id, name, level)
                    VALUES ('6e180abc-7c98-4265-b4e9-852cb91b067b', 21, 'Local development security checks performed', 3);
INSERT INTO activity_assessment (tenant_uid, activity_uid, status, criticality)
                    VALUES ('94839371-f311-42f7-82b1-75c1e1998f6c', '6e180abc-7c98-4265-b4e9-852cb91b067b', 0, 1);
INSERT INTO activity (uid, category_id, name, level)
                    VALUES ('07fe8c4f-ae33-4409-b1b2-cf64cfccea86', 21, 'Software Composition Analysis (client side)', 3);
INSERT INTO activity_assessment (tenant_uid, activity_uid, status, criticality)
                    VALUES ('94839371-f311-42f7-82b1-75c1e1998f6c', '07fe8c4f-ae33-4409-b1b2-cf64cfccea86', 0, 1);
INSERT INTO activity (uid, category_id, name, level)
                    VALUES ('e237176b-bec5-447d-a926-e37d6dd60e4b', 21, 'Static analysis for important client side components', 3);
INSERT INTO activity_assessment (tenant_uid, activity_uid, status, criticality)
                    VALUES ('94839371-f311-42f7-82b1-75c1e1998f6c', 'e237176b-bec5-447d-a926-e37d6dd60e4b', 0, 1);
INSERT INTO activity (uid, category_id, name, level)
                    VALUES ('6c05c837-8c99-46e2-828b-7c903e27dba4', 21, 'Static analysis for important server side components', 3);
INSERT INTO activity_assessment (tenant_uid, activity_uid, status, criticality)
                    VALUES ('94839371-f311-42f7-82b1-75c1e1998f6c', '6c05c837-8c99-46e2-828b-7c903e27dba4', 0, 1);
INSERT INTO activity (uid, category_id, name, level)
                    VALUES ('0cb2c39a-3cec-4353-b3ab-8d70daf4c9d2', 21, 'Test for Patch Deployment Time', 3);
INSERT INTO activity_assessment (tenant_uid, activity_uid, status, criticality)
                    VALUES ('94839371-f311-42f7-82b1-75c1e1998f6c', '0cb2c39a-3cec-4353-b3ab-8d70daf4c9d2', 0, 1);
INSERT INTO activity (uid, category_id, name, level)
                    VALUES ('9c776b4e-5895-4040-b63b-c74236ec71b3', 21, 'Test for compromised components', 3);
INSERT INTO activity_assessment (tenant_uid, activity_uid, status, criticality)
                    VALUES ('94839371-f311-42f7-82b1-75c1e1998f6c', '9c776b4e-5895-4040-b63b-c74236ec71b3', 0, 1);
INSERT INTO activity (uid, category_id, name, level)
                    VALUES ('ee68331f-9b1d-4f61-844b-b2ea04753a84', 21, 'Static analysis for all self written components', 4);
INSERT INTO activity_assessment (tenant_uid, activity_uid, status, criticality)
                    VALUES ('94839371-f311-42f7-82b1-75c1e1998f6c', 'ee68331f-9b1d-4f61-844b-b2ea04753a84', 0, 1);
INSERT INTO activity (uid, category_id, name, level)
                    VALUES ('297be001-8d94-41ee-ab29-207020d423c0', 21, 'Usage of multiple analyzers', 4);
INSERT INTO activity_assessment (tenant_uid, activity_uid, status, criticality)
                    VALUES ('94839371-f311-42f7-82b1-75c1e1998f6c', '297be001-8d94-41ee-ab29-207020d423c0', 0, 1);
INSERT INTO activity (uid, category_id, name, level)
                    VALUES ('a8d7d1f1-fc24-49ab-8fb6-f3a03da9c61d', 21, 'Dead code elimination', 5);
INSERT INTO activity_assessment (tenant_uid, activity_uid, status, criticality)
                    VALUES ('94839371-f311-42f7-82b1-75c1e1998f6c', 'a8d7d1f1-fc24-49ab-8fb6-f3a03da9c61d', 0, 1);
INSERT INTO activity (uid, category_id, name, level)
                    VALUES ('d17dbff0-1f10-492a-b4c7-17bb59a0a711', 21, 'Exclusion of source code duplicates', 5);
INSERT INTO activity_assessment (tenant_uid, activity_uid, status, criticality)
                    VALUES ('94839371-f311-42f7-82b1-75c1e1998f6c', 'd17dbff0-1f10-492a-b4c7-17bb59a0a711', 0, 1);
INSERT INTO activity (uid, category_id, name, level)
                    VALUES ('f4ff841d-3b2a-45d9-853e-5ec7ecbcb054', 21, 'Static analysis for all components/libraries', 5);
INSERT INTO activity_assessment (tenant_uid, activity_uid, status, criticality)
                    VALUES ('94839371-f311-42f7-82b1-75c1e1998f6c', 'f4ff841d-3b2a-45d9-853e-5ec7ecbcb054', 0, 1);
INSERT INTO activity (uid, category_id, name, level)
                    VALUES ('efa52cc8-6c5c-4ba2-a3d2-7164b0402f34', 21, 'Stylistic analysis', 5);
INSERT INTO activity_assessment (tenant_uid, activity_uid, status, criticality)
                    VALUES ('94839371-f311-42f7-82b1-75c1e1998f6c', 'efa52cc8-6c5c-4ba2-a3d2-7164b0402f34', 0, 1);
INSERT INTO category (id, dimension_id, name)
                VALUES (22, 5, 'Static depth for infrastructure');
INSERT INTO activity (uid, category_id, name, level)
                    VALUES ('d5e6303c-d5c6-4d59-b258-a3b9de38a07f', 22, 'Test for stored secrets in build artifacts', 1);
INSERT INTO activity_assessment (tenant_uid, activity_uid, status, criticality)
                    VALUES ('94839371-f311-42f7-82b1-75c1e1998f6c', 'd5e6303c-d5c6-4d59-b258-a3b9de38a07f', 0, 1);
INSERT INTO activity (uid, category_id, name, level)
                    VALUES ('c6e3c812-56e2-41b0-ae01-b7afc41a004c', 22, 'Test for stored secrets in code', 1);
INSERT INTO activity_assessment (tenant_uid, activity_uid, status, criticality)
                    VALUES ('94839371-f311-42f7-82b1-75c1e1998f6c', 'c6e3c812-56e2-41b0-ae01-b7afc41a004c', 0, 1);
INSERT INTO activity (uid, category_id, name, level)
                    VALUES ('621fb6a5-5c0a-4408-826a-068868bb031b', 22, 'Test cluster deployment resources', 2);
INSERT INTO activity_assessment (tenant_uid, activity_uid, status, criticality)
                    VALUES ('94839371-f311-42f7-82b1-75c1e1998f6c', '621fb6a5-5c0a-4408-826a-068868bb031b', 0, 1);
INSERT INTO activity (uid, category_id, name, level)
                    VALUES ('ddfe7c3c-b7a4-4cba-9041-b044d4a34e5b', 22, 'Test for image lifetime', 2);
INSERT INTO activity_assessment (tenant_uid, activity_uid, status, criticality)
                    VALUES ('94839371-f311-42f7-82b1-75c1e1998f6c', 'ddfe7c3c-b7a4-4cba-9041-b044d4a34e5b', 0, 1);
INSERT INTO activity (uid, category_id, name, level)
                    VALUES ('58825d22-1ce6-4748-af81-0ec9956e4129', 22, 'Test of virtualized environments', 2);
INSERT INTO activity_assessment (tenant_uid, activity_uid, status, criticality)
                    VALUES ('94839371-f311-42f7-82b1-75c1e1998f6c', '58825d22-1ce6-4748-af81-0ec9956e4129', 0, 1);
INSERT INTO activity (uid, category_id, name, level)
                    VALUES ('46d6a2a8-f9dc-4c15-9fc8-1723cfecbddc', 22, 'Test the cloud configuration', 2);
INSERT INTO activity_assessment (tenant_uid, activity_uid, status, criticality)
                    VALUES ('94839371-f311-42f7-82b1-75c1e1998f6c', '46d6a2a8-f9dc-4c15-9fc8-1723cfecbddc', 0, 1);
INSERT INTO activity (uid, category_id, name, level)
                    VALUES ('8fc3de67-7b8d-420b-8d24-f35928cfed6e', 22, 'Test the definition of virtualized environments', 2);
INSERT INTO activity_assessment (tenant_uid, activity_uid, status, criticality)
                    VALUES ('94839371-f311-42f7-82b1-75c1e1998f6c', '8fc3de67-7b8d-420b-8d24-f35928cfed6e', 0, 1);
INSERT INTO activity (uid, category_id, name, level)
                    VALUES ('837f8f90-adc2-4e6b-9ebb-60c2ee29494d', 22, 'Test for malware', 3);
INSERT INTO activity_assessment (tenant_uid, activity_uid, status, criticality)
                    VALUES ('94839371-f311-42f7-82b1-75c1e1998f6c', '837f8f90-adc2-4e6b-9ebb-60c2ee29494d', 0, 1);
INSERT INTO activity (uid, category_id, name, level)
                    VALUES ('cb6321aa-0fbf-4996-9e08-05ab26ef4c1e', 22, 'Test for new image version', 3);
INSERT INTO activity_assessment (tenant_uid, activity_uid, status, criticality)
                    VALUES ('94839371-f311-42f7-82b1-75c1e1998f6c', 'cb6321aa-0fbf-4996-9e08-05ab26ef4c1e', 0, 1);
INSERT INTO activity (uid, category_id, name, level)
                    VALUES ('7de0ae33-6538-45cd-8222-a1475647ba58', 22, 'Correlate known vulnerabilities in infrastructure with new image versions', 4);
INSERT INTO activity_assessment (tenant_uid, activity_uid, status, criticality)
                    VALUES ('94839371-f311-42f7-82b1-75c1e1998f6c', '7de0ae33-6538-45cd-8222-a1475647ba58', 0, 1);
INSERT INTO activity (uid, category_id, name, level)
                    VALUES ('26e1c6d5-5632-4ec7-80d2-e564b98732ad', 22, 'Software Composition Analysis', 4);
INSERT INTO activity_assessment (tenant_uid, activity_uid, status, criticality)
                    VALUES ('94839371-f311-42f7-82b1-75c1e1998f6c', '26e1c6d5-5632-4ec7-80d2-e564b98732ad', 0, 1);
INSERT INTO activity (uid, category_id, name, level)
                    VALUES ('13367d8f-e37f-4197-a610-9ffca4fde261', 22, 'Test of infrastructure components for known vulnerabilities', 4);
INSERT INTO activity_assessment (tenant_uid, activity_uid, status, criticality)
                    VALUES ('94839371-f311-42f7-82b1-75c1e1998f6c', '13367d8f-e37f-4197-a610-9ffca4fde261', 0, 1);
INSERT INTO category (id, dimension_id, name)
                VALUES (23, 5, 'Test Intensity');
INSERT INTO activity (uid, category_id, name, level)
                    VALUES ('ab0a4b51-3b18-43f1-a6fc-a98e4b28453d', 23, 'Default settings for intensity', 1);
INSERT INTO activity_assessment (tenant_uid, activity_uid, status, criticality)
                    VALUES ('94839371-f311-42f7-82b1-75c1e1998f6c', 'ab0a4b51-3b18-43f1-a6fc-a98e4b28453d', 0, 1);
INSERT INTO activity (uid, category_id, name, level)
                    VALUES ('598897a2-358e-441f-984c-e12ec4f6110a', 23, 'Regular automated tests', 2);
INSERT INTO activity_assessment (tenant_uid, activity_uid, status, criticality)
                    VALUES ('94839371-f311-42f7-82b1-75c1e1998f6c', '598897a2-358e-441f-984c-e12ec4f6110a', 0, 1);
INSERT INTO activity (uid, category_id, name, level)
                    VALUES ('1bd78cdd-ef11-4bb5-9b58-5af2e25fe1c5', 23, 'Deactivating of unneeded tests', 3);
INSERT INTO activity_assessment (tenant_uid, activity_uid, status, criticality)
                    VALUES ('94839371-f311-42f7-82b1-75c1e1998f6c', '1bd78cdd-ef11-4bb5-9b58-5af2e25fe1c5', 0, 1);
INSERT INTO activity (uid, category_id, name, level)
                    VALUES ('2ebfc421-8c76-415c-a3b0-fa518915bd10', 23, 'High test intensity', 3);
INSERT INTO activity_assessment (tenant_uid, activity_uid, status, criticality)
                    VALUES ('94839371-f311-42f7-82b1-75c1e1998f6c', '2ebfc421-8c76-415c-a3b0-fa518915bd10', 0, 1);
INSERT INTO activity (uid, category_id, name, level)
                    VALUES ('79ef8103-e1ed-4055-8df8-fd2b2015bebe', 23, 'Creation and application of a testing concept', 4);
INSERT INTO activity_assessment (tenant_uid, activity_uid, status, criticality)
                    VALUES ('94839371-f311-42f7-82b1-75c1e1998f6c', '79ef8103-e1ed-4055-8df8-fd2b2015bebe', 0, 1);
COMMIT;
