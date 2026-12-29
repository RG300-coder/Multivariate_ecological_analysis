##############################################################
############# Cluster analysis#########################################
#########################################################

## setwd()

birds <- read.csv("forest_birds.csv")



# First remove the first two columns so just the bird data
bird.com<-birds[,-1:-2]

# Then make the distance metric
bird.dist<-dist(bird.com)

# What does it look like?
bird.dist

clust<-hclust(bird.dist,method="ward.D2")
plot(clust, labels=birds$type)

install.packages("vegan")
 library(vegan)

 bird.dist2<-vegdist(bird.com, method="jaccard")
 clust<-hclust(bird.dist2, method="ward.D2")
 plot(clust,labels=forest_birds$type)

 bird.dist3<-vegdist(bird.com, method="jaccard", binary=TRUE)
 clust<-hclust(bird.dist3, method="ward.D2")
 plot(clust,labels=forest_birds$type)




 
 
 
#####################################################################
############# Principal Component Analysis (PCA) #########################################
################################################################
 

str(forest_diversity)

par(mfrow=c(3,4))
par(mar=c(3,4,2,0))
par(mgp=c(2,0.5,0))
plot(AGB~Richness,pch=16,ylab="Aboveground biomass\n (tonnes/ha)",xlab="Species richness", data=forest_diversity)
plot(AGB~Shannon,pch=16,ylab="Aboveground biomass\n (tonnes/ha)",xlab="Shannon diversity", data=forest_diversity)
plot(AGB~Simpson,pch=16,ylab="Aboveground biomass\n (tonnes/ha)",xlab="Simpson diversity", data=forest_diversity)
plot(AGB~Fisher,pch=16,ylab="Aboveground biomass\n (tonnes/ha)",xlab="Fisher's alpha", data=forest_diversity)
plot(AGB~PD,pch=16,ylab="Aboveground biomass\n (tonnes/ha)",xlab="Phylogenetic diversity", data=forest_diversity)
plot(AGB~sesPD,pch=16,ylab="Aboveground biomass\n (tonnes/ha)",xlab="Standardised effect size - PD", data=forest_diversity)
plot(AGB~MPD,pch=16,ylab="Aboveground biomass\n (tonnes/ha)",xlab="MPD", data=forest_diversity)
plot(AGB~sesMPD,pch=16,ylab="Aboveground biomass\n (tonnes/ha)",xlab="sesMPD", data=forest_diversity)
plot(AGB~MNTD,pch=16,ylab="Aboveground biomass\n (tonnes/ha)",xlab="MNTD", data=forest_diversity)
plot(AGB~sesMNTD,pch=16,ylab="Aboveground biomass\n (tonnes/ha)",xlab="sesMNTD", data=forest_diversity)


par(mfrow=c(1,1))


library(corrplot)
corrplot(cor(forest_diversity[,4:13]))
# [,4:13] subsets the forest_diversity data to columns 4:13

 pca<-prcomp(forest_diversity[,4:13])
 summary(pca)

biplot(pca)

pca<-prcomp(forest_diversity[,4:13],scale=TRUE)

summary(pca)

biplot(pca)

pca$rotation

pca$x[,1]
pca$x[,2]

forest_diversity$PC1<-pca$x[,1]
forest_diversity$PC2<-pca$x[,2]

head(forest_diversity)

mf<-lm(AGB ~ PC1 + PC2, data=forest_diversity)

plot(mf)


summary(mf)

 mf<-lm(log(AGB) ~ PC1 + PC2, data=forest_diversity)

plot(mf)
 summary(mf)

 mf<-lm(log(AGB) ~ PC1, data=forest_diversity)

plot(mf)
 summary(mf)


  mf<-lm(AGWP ~ PC1 + PC2, data=forest_diversity)
   plot(mf)


   summary(mf)








#####################################################################
############# NMDS Ordination and PERMANOVA #########################################
######################################################################

library(vegan)

bird.coms<-data.frame("Site"=c("A","B","C"),"RB_Shrike"=c(3,3,1),
                                               "Lapwing"=c(1,1,3),"Hawk_Owl"=c(1,0,0),
                                              "Pygmy_Owl"=c(0,1,0),"Cuckoo"=c(0,0,1))
vegdist(bird.coms[,-1],method="jaccard",binary=TRUE)


# The [,-1] removes the first column, Site, from the data before running the function, as it is not numeric
   View(bird.coms)
library(vegan)
bird.coms<-data.frame("Site"=c("A","B","C"),"RB_Shrike"=c(3,3,1),
                                               "Lapwing"=c(1,1,3),"Hawk_Owl"=c(1,0,0),
                                               "Pygmy_Owl"=c(0,1,0),"Cuckoo"=c(0,0,1))
vegdist(bird.coms[,-1],method="jaccard",binary=FALSE)



forest_birds <- read.csv("C:/Users/rober/Downloads/forest_birds.csv")

str(forest_birds)

# Remove categorical columns and store as new object
com.dat<-forest_birds[,-1:-2]

# Run NMDS ordination
ordi<-metaMDS(com.dat)

ordi

# Plot ordination
 plot(ordi)
 
   # Can customise this (?ordiplot to see the helpfile)
   # E.g.
   # plot(ordi,display="species",type="text")
   # Set up blank plot of the ordination
   plot(ordi,type="n")
 # Add ellipses to show the spread (standard deviation) of each forest type
   ordiellipse(ordi,groups=forest_birds$type, draw="polygon", col="gray")

 # Set up blank plot of the ordination
   plot(ordi,type="n")
 # Add ellipses to show the spread (standard deviation) of each forest type
   ordiellipse(ordi,groups=forest_birds$type, draw="polygon", col="gray")
 # Connect all points to the group centroid, including adding a label to show what each group is
   ordispider(ordi, groups=forest_birds$type, label=TRUE, pch=15)
 # Add points showing where each site is
   points(ordi, pch=16, cex=2)

mf <- adonis2(com.dat ~ type, data=birds)
mf



##########################################################################################
##Environmental Associations with Community Composition#############
#####################################################################################


sm <- read.csv("C:/Users/rober/Downloads/saltmarsh.csv")
   View(saltmarsh)

sm.nmds <- metaMDS(saltmarsh[,2:25],try=5,trymax=5) # saltmarsh[,2:25] subsets the sm dataframe to columns 2:25

 #Print stress score
   sm.nmds$stress

 # Defualt plot
   plot(sm.nmds)
 # Use envfit to model how each environmental variable relates to the ordination axes
   smenv<- envfit(sm.nmds, saltmarsh[26:30], permu = 999, na.rm = TRUE)
 # See output
   smenv

# Now plot the ordination and plot the relationships with environmental variables
ordiplot(sm.nmds,type="n")
points(sm.nmds,pch=16,col="gray")
plot(smenv, p.max = 0.05) # p.max=0.05 means we only plot signficiant relationships

ordiplot(sm.nmds,type="n")
points(sm.nmds,pch=16,col="gray")
ordisurf(sm.nmds, sm$tidal.height, add=TRUE)

# Make data frame with community data
com.dat<-sm[,2:25]

# Make data frame with environmental data (only looking at a few for speed)
env.dat<-sm[,26:28]

# Fit model
mf<-bioenv(com.dat,env.dat)

# View output
mf # Correlation is the correlation between the environmental data and the community data
# View potential model combinations

summary(mf)
