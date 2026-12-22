clear; close all; clc;
warning('off','MATLAB:print:ContentTypeImageSuggested');
p = parameters();
[design,history] = response_case(p,p.frequencies(3));
