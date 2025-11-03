function [b1prof]=getB1prof(slr,n)
    si=(slr(:,1)==180)*-1;
    si(si==0)=1;
    b1prof=slr(:,2).*si;
    if n>1
    for i=1:n:size(slr,1)
        b1prof1(int16((i-1)/n+1))=sum(b1prof(i:i+n-1));
    end
    b1prof=b1prof1;
    end
    b1prof=b1prof/sum(b1prof);
end