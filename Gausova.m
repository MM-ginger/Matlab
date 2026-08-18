function [Aq] = Gausova(A,b)
    [m,n] = size(A);
    k = length(b);
    if k == m
        Aq = [A, b];
        %Aq = [A, b'];
        for i = 1:m
            for j = i+1:m
                %if Aq(i,j) == 0
                   v = Aq(i,i).*Aq(j,:) - Aq(j,i).*Aq(i,:);
                   Aq(j,:) = v;
                %end
                k = i + 1;
                if Aq(i,i) == 0
                   while Aq(i,k) == 0 || k<n
                        k = k+1;
                   end
                   if A(i,k) ~= 0
                    u = Aq(:,k);
                    Aq(:,k) = Aq(:,i);
                    Aq(:,j) = u;
                   elseif k == n && A(i,k) == 0
                        A(i,:) = [];
                   end
                end
                %if Aq(i,j) ~= 0
                %end

            end
        end
    else
        disp("Not working");
        return;
    end
end