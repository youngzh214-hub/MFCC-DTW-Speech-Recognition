function [distance, path] = dtw_distance(template, query)
    % 计算两个时间序列（可能长度不同）之间的DTW距离
    % 输入:
    %   template: 模板序列，矩阵大小为 features x template_len
    %   query:    待查询序列，矩阵大小为 features x query_len
    % 输出:
    %   distance: 两个序列之间的DTW距离
    %   path:     最佳匹配路径（可选）

    % 1. 检查输入有效性
    if isempty(template) || isempty(query)
        error('输入序列不能为空！');
    end
    
    % 确保特征维度相同
    if size(template, 1) ~= size(query, 1)
        error('模板与查询序列的特征维度必须相同！');
    end
    
    % 2. 特征归一化 (Z-score归一化，关注形状而非绝对值)
    % 分别对每个序列进行归一化，消除幅度差异
  template_norm = (template - mean(template, 2)) ./ std(template, 0, 2);
template_norm(isnan(template_norm)) = 0;

query_norm = (query - mean(query, 2)) ./ std(query, 0, 2);
query_norm(isnan(query_norm)) = 0; % 处理标准差为零的情况
    
    % 3. 获取序列长度
    n = size(template_norm, 2); % 模板长度
    m = size(query_norm, 2);    % 查询序列长度
    
    % 4. 初始化累积距离矩阵
    D = inf(n+1, m+1); % 初始化为无穷大
    D(1,1) = 0;        % 起点
    
    % 5. 计算累积距离矩阵 (动态规划)
    for i = 1:n
        for j = 1:m
            % 计算当前帧的代价（使用欧氏距离）
            cost = norm(template_norm(:, i) - query_norm(:, j));
            
            % 寻找最小累积成本的路径
            D(i+1, j+1) = cost + min([D(i, j), D(i, j+1), D(i+1, j)]);
        end
    end
    
    % 6. 最终距离为累积距离矩阵右下角的值
    distance = D(n+1, m+1);
    
    % 7. 可选：回溯最佳路径
    if nargout > 1
        i = n;
        j = m;
        path = [i, j];
        
        while (i > 1) || (j > 1)
            if i == 1
                j = j - 1;
            elseif j == 1
                i = i - 1;
            else
                [~, minIndex] = min([D(i, j), D(i, j+1), D(i+1, j)]);
                switch minIndex
                    case 1
                        i = i - 1;
                        j = j - 1;
                    case 2
                        i = i - 1;
                    case 3
                        j = j - 1;
                end
            end
            path = [path; i, j]; %#ok<AGROW>
        end
        
        path = flipud(path); % 反转路径，从起点到终点
        distance = distance / size(path, 1);
    end
end