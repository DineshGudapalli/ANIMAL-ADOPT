const cds = require('@sap/cds');
const { SELECT, INSERT } = require('@sap/cds/lib/ql/cds-ql');
const { add } = require('@sap/cds/lib/srv/middlewares');

module.exports = class AdopterService extends cds.ApplicationService {
    async getDefaults(entity, id) {
        const { Adopters } = cds.entities;
        const { user } = cds.context;
        const result = await SELECT.one(Adopters).columns(['address', 'phone', 'email']).where({
            createdBy: user.id
        });
        if (result) {
            const { address, phone, email } = result;
            return {
                name: "",
                address: address,
                phone: phone,
                email: email,
                applicationSummary: "",
                update: ""
            }
        }
        else {
            return {
                name: "",
                address: "",
                phone: "",
                email: "",
                applicationSummary: "",
                update: ""
            }
        }
    }
    async init() {
        this.on("READ", "Animals", async (req) => {
            const { Animals } = cds.entities;
            const { func } = req.query.SELECT.columns[0];
            let result;
            if (func == 'count') {
                return cds.run(req.query);
            } else {
                result = await SELECT.from(Animals).columns(a => {
                    a`.*`,
                        a.healthStatus((hs) => {
                            hs.name;
                            hs.criticality;
                        }),
                        a.adoptionStatus((as) => {
                            as.name;
                        }),
                        a.adopter`[createdBy = ${req.user.id}]`((ad) => {
                            ad.email, ad.name, ad.phone, ad.address;
                        })
                });//.where(req.query.SELECT.where);
                result.$count = result.length;
            }

            return result;

        });
        this.on("DELETE", "AdoptionApplications", async (req) => {
            const { Animals, AdoptionApplications } = cds.entities;
            //Get the Adoption Application ID
            const { ID } = req.data;
            //Select the animal ID against the Application
            const { animal_ID } = await SELECT.one(AdoptionApplications, (A) => A.animal_ID).where({ ID: ID });

            //Delete the selected Application
            await DELETE.from(AdoptionApplications).where({ ID: ID });

            //update the Animal adoption status also remove the adopter linkage
            await update.entity(Animals).with({
                adoptionStatus_code: 'A',
                adopter_ID: null
            }).where({ ID: animal_ID });
        });
        this.on('adopt', 'Animals', async (req) => {
            const { Animals, AdoptionApplications } = cds.entities;
            const { applicationSummary } = req.data;
            const adopterID = await this.getAdopterID(req);
            const animalID = req.params[0];
            //Create entry for AdoptationApplication
            await INSERT.into(AdoptionApplications).entries({
                adopter_ID: adopterID,
                animal_ID: animalID,
                applicationSummary: applicationSummary
            });
            await update.entity(Animals).with({
                adoptionStatus_code: 'P',
                adopter_ID: adopterID
            }).where({ ID: animalID });
        })
        return super.init();
    }
    async getAdopterID(req) {
        const { Adopters } = cds.entities;
        const { name, address, phone, email, update } = req.data;
        const result = await SELECT.one(Adopters, (A) => A.ID).where({ createdBy: req.user.id });
        if (!result) {
            await INSERT.into(Adopters).entries({
                name: name, address: address, phone: phone, email: email
            });
            const { ID } = await SELECT.one(Adopters, (A) => A.ID).where({ createdBy: req.user.id });
            return ID;
        } else {
            const { ID } = result
            if (update) {
                await update.entity(Adopters).with({
                    name: name,
                    address: address,
                    phone: phone,
                    email: email
                }).where({ ID: ID });
            }
            return ID;
        }
    }
}