function [x] = Cramer(A,b)
    [m,n] = size(A);
    k = length(b);
    x = zeros(m,1);
    
    if m ~= n 
        disp('Matrix A nie je stvorcova. Zadajte stvorcovu maticu');
        x = [];
    elseif m ~= k
        disp("Vektor b nema vhodny rozmer voci matici A.");
        x = [];
    elseif det(A) == 0
        disp('Matica A nie je regularna, nemozeme poucit Cramer. pravidlo.');
        x = [];
    else
        D = det(A);
        for i = 1:n
            Ab = A; 
            Ab(:,i) = b;
            Dx = det(Ab);
            x(i,1) = Dx / D;
        end
    end
end