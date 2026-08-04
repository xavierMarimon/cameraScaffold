function [compact3, L_compactness] = compute_compactness(area_pores_cm2,peri_pores_cm, L_pores)
    %Blank array
    L_compactness = L_pores;
    Npores= length(area_pores_cm2);
    compact =zeros(Npores,1);
    compact2 =zeros(Npores,1);
    compact3 =zeros(Npores,1);
    for k = 1: Npores
        %Calculate the compactness using the formula C(S) = A(S)/P(S)^2/(pi*4)
        c = area_pores_cm2(k,1)/((peri_pores_cm(k,1)^2)/(4*pi));
        compact(k,1) = (c);
    end

    
    for k = 1:Npores
        if compact(k,1) > (pi/4)
            %diferencia con el c(circle)
            compact2(k,1) = compact(k,1)-(pi/4);
            compact3(k,1) = (((pi/4) - compact2(k,1))/(pi/4))*100;
        else 
            compact3(k,1) = (compact(k,1)/(pi/4))*100;
        end
    end
    for k = 1:Npores
        L_compactness(L_compactness==k)= compact3(k,1);
    end

for k = 1:Npores
    c(k,1) = compact(k,1);
    c(k,2) = abs(c(k,1)-(pi/4));
    c(k,3) = c(k,1)/(pi/4);
    c(k,4) = compact3(k,1);
end

    
end
