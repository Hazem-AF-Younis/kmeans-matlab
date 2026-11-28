clear;
 close all;
 clc;
 
        points=input('How many points? ');%500
        cluster_runs=input('How many iterations? ');%15
        dimensions=input('How many dimensions? ');
        Groups=input('How many Clusters? ');
        for v= 1:dimensions                    %all random vectors
        randos(v,:)=-010+1800.*randn(1,points);
        end;
        
        for cc=1:Groups  %calu euc distance
        centroids(:,cc)=[randos(1:dimensions,cc:cc)];
        centvec(:,cc)=cc;
        end;
         scatter(randos(1:1,1:points),randos(2:2,1:points),15,'filled','blue');hold on;
         gscatter(centroids(1:1,1:Groups)',centroids(2:2,1:Groups)',centvec','rgkm','xxxx',22);hold on;pause;
%         scatter(centroids(1:1,1:Groups),centroids(2:2,1:Groups),130,'x','red');hold on;
      for oats=1:cluster_runs
        for cc=1:Groups  %calu euc distance
        %%gg=sqrt(sum(bsxfun(@minus,randos(1:dimensions,1:points),randos(1:dimensions,cc:cc)).^2,1));
        gg=sqrt(sum(bsxfun(@minus,randos(1:dimensions,1:points),centroids(1:dimensions,cc:cc)).^2,1));
        holder(cc,:)=gg;
        end;
                randos(dimensions+1:dimensions+Groups,1:points)=holder;
        
        for cc=1:points  %assigning clusters based on min distance
        [themin,idex]=min(randos(dimensions+1:dimensions+Groups,cc:cc));
        minvector(:,cc)=idex;
        end;
        randos(dimensions+Groups+1:dimensions+Groups+1,1:points)=minvector;
        
         clustercounter=Groups;
         sasa=[];

       for ff=1:Groups   %calculating new centroids
           % hold off;
           sasa=[];
                              
        for cc=1:points
            if randos(Groups+dimensions+1,cc:cc)==ff
                    centoo(:,:)=randos(1:dimensions,cc:cc);
                    sasa=[sasa,centoo];
                    [r,c]=size(sasa);
                    centroids(:,ff)=sum(sasa,2)./c;
                    if ff==1
                    scatter(sasa(1:1,1:c),sasa(2:2,1:c),15,'filled','red');hold on;%pause;
                    elseif ff==2
                       scatter(sasa(1:1,1:c),sasa(2:2,1:c),15,'filled','green');hold on;%pause;
                    elseif ff==3
                        scatter(sasa(1:1,1:c),sasa(2:2,1:c),15,'filled','black');hold on;%pause;
                    elseif ff==4
                        scatter(sasa(1:1,1:c),sasa(2:2,1:c),15,'filled','magenta');hold on;%pause;
                    end;
                    
                   % gscatter(randos(1:1,1:cc)',randos(2:2,1:cc)',centvec','rgkm','....',15);hold on;
                    %scatter(randos(1:1,1:points),randos(2:2,1:points),15,'filled','blue');hold on;
                    %centvec(:,ff)=ff;
             end;
             %gscatter(randos(1:1,1:points)',randos(2:2,1:points)',centvec','rgkm','....',15);hold on;
        end;
       
              % gscatter(centroids(1:1,1:Groups)',centroids(2:2,1:Groups)',centvec','rkgb','xxxx',122);hold on;
       end;
       gscatter(centroids(1:1,1:Groups)',centroids(2:2,1:Groups)',centvec','rgkm','xxxx',22);pause;hold off;
     % gscatter(centroids(1:1,1:Groups)',centroids(2:2,1:Groups)',centvec','rgkm','xxxx',22)
       %legend('data','k1','k2','k3','k4');
       %pause;
      %scatter(centroids(1:1,1:Groups),centroids(2:2,1:Groups),130,'x',color);hold on;
      end;
      
%       x = hospital.Age;
% y = hospital.Weight;
% g = {hospital.Sex,hospital.Smoker};
% gscatter(centroids(1:1,1:Groups),centroids(2:2,1:Groups),'rkgb','o*',8,'on','Age','Weight')
% legend('Location','northeastoutside')