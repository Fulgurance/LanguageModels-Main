class Target < ISM::Software

    def prepare
        super

    end
    
    def build
        super

        makeSource(path: buildDirectoryPath)
    end

    def prepareInstallation
        super

        copyFile("#{buildDirectoryPath}llama-*","#{builtSoftwareDirectoryPath}#{Ism.settings.rootPath}/")
    end

end
