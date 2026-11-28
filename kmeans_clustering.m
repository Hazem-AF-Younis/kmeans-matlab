 %Example: Evaluate the function  x*exp(-x^2-y^2) 
            % over the range  -2 < x < 2,  -4 < y < 4,
 clear;
 close all;
 
        entries=20;
        randoms= -00+1200.*randn(1,entries);
        randoms2= 00+1200.*randn(1,entries);
        mew= mean(randoms);
        mew2=mean(randoms2);
        varies= var(randoms);
        varies2= var(randoms2);
        std_dev=sqrt(varies);
        std_dev2=sqrt(varies2);
        Deviation= std(randoms);
        Deviation2= std(randoms2);
        vmeans=[mew,mew2];
        sigmom=[Deviation,Deviation2];
        cof=cov(vmeans,sigmom);
        tx = -250:5:250; %bounds for x grid
        ty = -250:5:250; %bounds for grid y axis
        [X,Y] = meshgrid(tx,ty); %cretaes the grid using x and y dimensions defined by tx and ty
        %mvnpdf:
        Z=mvnpdf([X(:) Y(:)],vmeans,sigmom); %creates multivariatyenormal probablitydensfunc using the meshgrid and covariance creates a vector
        Z = reshape(Z,length(tx),length(ty)); %reshapes vector into matrix because we need matrix to plot Z but x and y are matrices in surf
        surf(tx,ty,Z);
        %mesh(Z);
        xlabel("X-axis");
        ylabel("Y-Axis");
        zlabel("PDF at each point");
        legend({'Probability Density Function'},'Location','northeast');
        
        figure; scatter(randoms,randoms2,12,'filled','green'); % figure used to plot 2 separate graphs
        hold on;
        
        
      
        xbound= -5000: 10: 5000;
        regline=xbound;
        plot(xbound,regline);
        %hold off;
        xlabel("X-axis");
        ylabel("Y-Axis");
        zlabel("PDF at each point");
%===================================END OF PDF PLOT===========================================%
        %legend({'Scatter Points of Random'})%'Trend LIne'},'Location','northeast');
        %pcolor(X,Y,Z);
        all_randoms= [randoms ;randoms2];
        %figure;plot(randoms,'bo');
        %hold on;
        %plot(randoms2,'ro');
        %hold off;
        %axis([-130 130 -130 130]);
        %legend({'randoms','randoms2'},'Location','northeast');
        %IDX= kmeans(all_randoms,2);
        %figure;plot(IDX);
        %eucdis=pdist(all_randoms,'euclidean');
        %all randoms is the matrix of both random vectors
        %the idea here is toto define random centroids as a start
        %then i made a vector to calculate the distance between the 2
        %centroids and all the other entries
        %i then grabbed the minimum distance from both these calculations
        %as we had all the differnet entry distances and their distance
        %from the 2 centroids
        %then i picked the minimum of those as that will be the centroid
        %assigned to the cluster
        %figure,
        centroid1= [all_randoms(1,1); all_randoms(2,1)];    %assign random centroid 1
        centroid2= [all_randoms(1,10); all_randoms(2,10)];    %assign random centroid 2
        indexloop=1;
        for clustering=1:500
            if clustering<indexloop
            indexloop=indexloop+1;
            end;
        for g= 1:entries
            eucdistv1= sqrt((centroid1(1,indexloop)-all_randoms(1,g))^2+(centroid1(2,indexloop)-all_randoms(2,g))^2); %calculate euclidian distance of all points from centroid 1
            eucdistv2= sqrt((centroid2(1,indexloop)-all_randoms(1,g))^2+(centroid2(2,indexloop)-all_randoms(2,g))^2); %calculate euclidian distance of all points from centroid 2
            a = [eucdistv1; eucdistv2]; %assign euc distances 1 and 2 to vector a
            edistances(:,g)= a; %fill edistances with all eucdistances found in a
            [kk,k]=min([edistances(1,g),edistances(2,g)]);  %kk= min eucdistance 1 or 2 %k= cluster assignment
            mindistvector(:,g)=kk;  %fill vector with all minimum distances picked
            clusterselectorvector(:,g)=k;   %fill vector with all cluster assignment corresponding to min distance calculated
        end;
        clusteranddist=[mindistvector;clusterselectorvector]; %group min dist and cluster assignment together
        
        for jj= 1:entries
            %dummy_indx1=[all_randoms(1,jj); all_randoms(2,jj)]
            if clusteranddist(2,jj)==1
                indxc1(:,jj)=[all_randoms(1,jj); all_randoms(2,jj)]; %grab points associated with cluster 1
                indxc2(:,jj)=[777777;777777]; %filling the spot for other vector with dummy number since zero could be a distance
            elseif clusteranddist(2,jj)==2
                indxc2(:,jj)=[all_randoms(1,jj); all_randoms(2,jj)]; %%grab points associated with cluster 2
                indxc1(:,jj)=[777777;777777];
            end;
        end;
        [Rowsindxc1,Columnsindxc1]=size(indxc1); % return size of cluster 1 data vector
        [Rowsindxc2,Columnsindxc2]=size(indxc2); % return size of cluster 2 data vector
        c1divisor=0;
        c2divisor=0;
        c1dividendx=0;
        c1dividendy=0;
        c2dividendx=0;        
        c2dividendy=0;
        for mm= 1: Columnsindxc1    %taking the mean of the minimum distances calculated from point1 and 2
            if indxc1(1,mm)~=777777
                c1divisor=c1divisor+1;
                c1dividendx=c1dividendx+indxc1(1,mm);
                c1dividendy=c1dividendy+indxc1(2,mm);
            elseif indxc2(1,mm)~=777777
                c2divisor=c2divisor+1;
                c2dividendx=c2dividendx+indxc2(1,mm);
                c2dividendy=c2dividendy+indxc2(2,mm);
            end;
        end;
        
        meanx1=c1dividendx/c1divisor;
        meanx2=c2dividendx/c2divisor;
        meany1=c1dividendy/c1divisor;
        meany2=c2dividendy/c2divisor;
        newc1(:,indexloop)=[meanx1; meany1]; % problem only has 1 value when it shud stak on
        newc2(:,indexloop)=[meanx2; meany2];
        
        centroid1=newc1;
        centroid2=newc2;
        %nnewc1(:,clustering)=[newc1(1,1);newc1(2,1)];
        %nnewc2(:,clustering)=[newc2(1,1);newc2(2,1)];
        scatter(newc1(1,indexloop),newc1(2,indexloop),12,'filled','red');
        hold on;
        scatter(newc2(1,indexloop),newc2(2,indexloop),12,'filled','blue');
        hold on;
        end;
        hold off;
        
%the problem is multiple points are plotted for indexloop=1 its only
%supposed to plot the first 2 centroids..... also indexloop is not even
%incrementing idk why and if i try to use the "clustering" index defined in
%the foor loop i get an error for out of bounds :>(
        
        
        % meanv1= meanv1+ c1distmeanvector(1,m);
            %end;     
            
            %return index of cluster 1 distances
        %return index of cluister 2 distances
        %use these indices to grab the points from allrandoms
        %average the x and y coordinates of these points and thats ur new cluster
        
        %{
meanv1=0;
       meanv2=0;
        mean1divisor=0;
        mean2divisor=0;
       for z= 1:entries            
            if clusteranddist(2,z)==1   %if the distance belongs to cluster 1
                c1distmeanvector(:,z)= clusteranddist(1,z);% assign it to this vector to calculate the mean
                c2distmeanvector(:,z)= 987654;  %fill in 987654 dummy number if the cluster assignment isn't 1 for 1st vector for means
            elseif clusteranddist(2,z)==2
                c2distmeanvector(:,z)= clusteranddist(1,z);
                c1distmeanvector(:,z)= 987654;
            end;
       end;
        
        [Rowsmeanvector1,Columnsmeanvector1]=size(c1distmeanvector);    %returns size of c1distmeanvector
        [Rowsmeanvector2,Columnsmeanvector2]=size(c2distmeanvector);    %returns size of c2distmeanvector
        for m= 1: Columnsmeanvector1    %taking the mean of the minimum distances calculated from point1
            if c1distmeanvector(1,m)~=987654
                mean1divisor= mean1divisor+1;
                meanv1= meanv1+ c1distmeanvector(1,m);
            end;     
        end;
        for j=1:Columnsmeanvector2  %taking the mean of the minimum distances calculated from point2
            if c2distmeanvector(1,j)~=987654
                mean2divisor= mean2divisor+1;
                meanv2= meanv2+ c2distmeanvector(1,j);
            end;  
        end;
             %clear all;
        mean1=meanv1/mean1divisor;
        mean2=meanv2/mean2divisor;
        
        %}
        
        %newc1=[mean1,Columnsmeanvector1];
        %newc2=[mean2,Columnsmeanvector2];
        %for k=1:entries
            
                
       % for k= 1:15
                %    eucdistv1= sqrt((centroid1(1)-all_randoms(k,1))^2+(centroid1(2)-all_randoms(k,2))^2);
                 %   eucdistv2= sqrt((centroid2(1)-all_randoms(k,1))^2+(centroid2(2)-all_randoms(k,2))^2);
                  %  themindist=min([eucdistv1 eucdistv2]);
                    
                  % if themindist == eucdistv1
                  %   centroid1=[centroid1(1)/2 centroid1(2)/2];
                  %   scatter(centroid1(1),centroid1(2));
                  % hold on;
                  % else
                   %   centroid2=[centroid2(1)/2 centroid2(2)/2];
                    %  scatter(centroid2(1),centroid2(2));
                  % hold on;
                  % end;            
        %end;
        %hold off;
        %figure;scatter(centroid1,centroid2);
        %eucdistv1=sqrt((centroid1(1)-all_randoms(:,1)).^2+(centroid1(2)-all_randoms(:,2)).^2);
        %eucdistv2=sqrt((centroid2(1)-all_randoms(:,1)).^2+(centroid1(2)-all_randoms(:,2)).^2);
       % eucdist1=min(eucdistv1);
      %  eucdist2=min(eucdistv2);
      %  euc_select=min([eucdist1 eucdist2]);
       % newc1=[]
        %figure; plot(centroid1,centroid2,12,'filled','red'); % clustered 
        
        %for k=1:900
           %text(all_randoms(k,1),all_randoms(k,2),num2str(IDX(k)));hold on;
       % end;
       
      