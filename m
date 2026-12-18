Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=192.19.166.231
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797558974;
	b=K9B8Exy9DvCN3TFSdctj6IJWkMnObsTsbtI9zqGZ/soQigfYnJ4PCISITp92vW1NwRFa
	 tfev4+E9mGDYnthj8/OiX6k9O1Da+vMgWxQynmKqZcqhJyQOmdS7iyjcHzCJ9DFXq/ul/
	 4g9jKnFjZaeHtzXKAIP0uV4d1ylBs9ACqsjAstqqlwNhlJ9oszEwHH9jjCG/A1CKHyGYX
	 hib8LueLOvI9Se1is/YnvNnxqZloUlZsFPqiY3o0XLmgMWJMY1/rSciST03ET7ZgYy8rh
	 0pTAW6kJO5hmZMfjcIU2fRKq4xLpyh7YBNkUnKqBxfmqvHO5fwddbMg8aXOuxUoc1Nw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797558974;
	h=DMARC-Filter:Received:DKIM-Filter:DKIM-Signature:Received:From:To:Cc:
	 Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=N2oWNT5ntD9c90TqEoNA/lJKOT7UIoay5igulITbKa0=;
	b=lIVfF/qLBtd6JFyM/Gm+mPSUr8buLYLezVA/ELS4tG7hfU/kvvtrOEY06uxDiAJuXw9E
	 /uqHn6q+f1/iy33fiV+JvLsFONzU7prbuscFbOUKJqg8M0+UmKxW4T+bClFgGCyCXVLPe
	 2jBQX2i5X9Ft5PBW/LKvi8i1K35BLu8dUKFU7CMSE/aA0OhelYJpscG5UItG/wO9BhvfD
	 f6IP9UyMrSaKo47VnAMoNJpgebhvFMPdMxad4YHEYM7TbxnieM1aRPMUcdPvRoQZ8El1j
	 iQmYLPTX7krX9WH5KcqrBqbj8wrwIA+GEfGzhgvfV6Qnl85OaN96qyr6gNqic48t+Qg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=broadcom.com;
	spf=fail smtp.mailfrom=broadcom.com;
	dkim=pass header.d=broadcom.com header.i=@broadcom.com header.a=rsa-sha256 header.s=dkimrelay header.b=LkFny0+I;
	arc=none smtp.remote-ip=192.19.166.231
Received: from relay.smtp-ext.broadcom.com (relay.smtp-ext.broadcom.com [192.19.166.231])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6EC01606A692;
	Fri, 18 Dec 2026 01:56:12 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 6EC01606A692
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=broadcom.com
Authentication-Results: smtp.subspace.kernel.org; spf=fail smtp.mailfrom=broadcom.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=broadcom.com header.i=@broadcom.com header.a=rsa-sha256 header.s=dkimrelay header.b=LkFny0+I
Received: from mail-lvn-it-01.broadcom.com (mail-lvn-it-01.lvn.broadcom.net [10.36.132.253])
	by relay.smtp-ext.broadcom.com (Postfix) with ESMTP id 1BB77C0027C0;
	Thu, 17 Dec 2026 17:56:06 -0800 (PST)
DKIM-Filter: OpenDKIM Filter v2.11.0 relay.smtp-ext.broadcom.com 1BB77C0027C0
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple; d=broadcom.com;
	s=dkimrelay; t=1797558966;
	bh=fS2LCd63hkgHMM87KMFEgfXnp0QnVOcNtbJPYLFfJf4=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References:From;
	b=LkFny0+IrrFhkZekBXorU78wL4icy514vCoYgbWakimoKrwcV4VlTytYcfoMfhUWu
	 1Ow1QmCeyITg6XOjffeg+mQE1na1NmBgEwfwBlfTDipWuMW0vAThhdKI0GIngtZsCt
	 oh6SuqOET8fO/0ZfrHspy5gCGHitxe63JQtjcpTU=
Received: from lvnvdb8054.lvn.broadcom.net (lvnvdb8054.lvn.broadcom.net [10.17.214.29])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature RSA-PSS (2048 bits) server-digest SHA256)
	(No client certificate requested)
	by mail-lvn-it-01.broadcom.com (Postfix) with ESMTPSA id 0CE93AA2;
	Thu, 17 Dec 2026 17:56:06 -0800 (PST)
From: "Jitendra Vegiraju" <jitendra.vegiraju@broadcom.com>
To: netdev@vger.kernel.org
Cc: maxime.chevallier@bootlin.com,
	andrew+netdev@lunn.ch,
	davem@davemloft.net,
	edumazet@kernel.org,
	kuba@kernel.org,
	pabeni@redhat.com,
	mcoquelin.stm32@gmail.com,
	alexandre.torgue@foss.st.com,
	jitendra.vegiraju@broadcom.com,
	richardcochran@gmail.com,
	linux@armlinux.org.uk,
	ast@kernel.org,
	daniel@iogearbox.net,
	hawk@kernel.org,
	john.fastabend@gmail.com,
	sdf@fomichev.me,
	linux-kernel@vger.kernel.org,
	linux-stm32@st-md-mailman.stormreply.com,
	linux-arm-kernel@lists.infradead.org,
	bcm-kernel-feedback-list@broadcom.com,
	bpf@vger.kernel.org,
	horms@kernel.org,
	florian.fainelli@broadcom.com,
	quic_abchauha@quicinc.com,
	mohd.anwar@oss.qualcomm.com,
	lorenzo.bianconi@oss.qualcomm.com
Subject: [PATCH net-next v10 4/4] net: stmmac: Add BCM8958x driver to build system
Date: Thu, 17 Dec 2026 17:56:00 -0800
Message-ID: <20261218015600.162555-5-jitendra.vegiraju@broadcom.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261218015600.162555-1-jitendra.vegiraju@broadcom.com>
References: <20261218015600.162555-1-jitendra.vegiraju@broadcom.com>
X-Mailing-List: bpf@vger.kernel.org
List-Id: <bpf.vger.kernel.org>
List-Post: <mailto:bpf@vger.kernel.org>
List-Help: <mailto:bpf+help@vger.kernel.org>
List-Subscribe: <mailto:bpf+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:bpf+unsubscribe@vger.kernel.org>
List-Owner: <mailto:bpf+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit

From: Jitendra Vegiraju <jitendra.vegiraju@broadcom.com>

Add PCI driver for BCM8958x to the linux build system and
update MAINTAINERS file.

Signed-off-by: Jitendra Vegiraju <jitendra.vegiraju@broadcom.com>
---
 MAINTAINERS                                  |  8 ++++++++
 drivers/net/ethernet/stmicro/stmmac/Kconfig  | 11 +++++++++++
 drivers/net/ethernet/stmicro/stmmac/Makefile |  1 +
 3 files changed, 20 insertions(+)

diff --git a/MAINTAINERS b/MAINTAINERS
index 0675dbf094ac..7b63c42d10fa 100644
--- a/MAINTAINERS
+++ b/MAINTAINERS
@@ -5432,6 +5432,14 @@ N:	brcmstb
 N:	bcm7038
 N:	bcm7120
 
+BROADCOM BCM8958X ETHERNET DRIVER
+M:	Jitendra Vegiraju <jitendra.vegiraju@broadcom.com>
+L:	bcm-kernel-feedback-list@broadcom.com
+L:	netdev@vger.kernel.org
+S:	Maintained
+F:	drivers/net/ethernet/stmicro/stmmac/dw25gmac.*
+F:	drivers/net/ethernet/stmicro/stmmac/dwmac-brcm.c
+
 BROADCOM BCMBCA ARM ARCHITECTURE
 M:	William Zhang <william.zhang@broadcom.com>
 M:	Anand Gore <anand.gore@broadcom.com>
diff --git a/drivers/net/ethernet/stmicro/stmmac/Kconfig b/drivers/net/ethernet/stmicro/stmmac/Kconfig
index c6559e749c0c..844339e1e7be 100644
--- a/drivers/net/ethernet/stmicro/stmmac/Kconfig
+++ b/drivers/net/ethernet/stmicro/stmmac/Kconfig
@@ -407,6 +407,17 @@ config DWMAC_LOONGSON
 	  This selects the LOONGSON PCI bus support for the stmmac driver,
 	  Support for ethernet controller on Loongson-2K1000 SoC and LS7A1000 bridge.
 
+config DWMAC_BRCM
+	tristate "Broadcom XGMAC support"
+	depends on PCI
+	depends on COMMON_CLK
+	select STMMAC_LIBPCI
+	help
+	  Support for ethernet controllers on Broadcom BCM8958x SoCs.
+	  This selects Broadcom XGMAC specific PCI bus support for the
+	  stmmac driver. This driver provides the glue layer on top of the
+	  stmmac driver required for the Broadcom BCM8958x SoC devices.
+
 config DWMAC_MOTORCOMM
 	tristate "Motorcomm PCI DWMAC support"
 	depends on PCI
diff --git a/drivers/net/ethernet/stmicro/stmmac/Makefile b/drivers/net/ethernet/stmicro/stmmac/Makefile
index e0a41307dd0a..c6c1b4704e90 100644
--- a/drivers/net/ethernet/stmicro/stmmac/Makefile
+++ b/drivers/net/ethernet/stmicro/stmmac/Makefile
@@ -52,4 +52,5 @@ obj-$(CONFIG_STMMAC_PCI)	+= stmmac-pci.o
 obj-$(CONFIG_DWMAC_INTEL)	+= dwmac-intel.o
 obj-$(CONFIG_DWMAC_LOONGSON)	+= dwmac-loongson.o
 obj-$(CONFIG_DWMAC_MOTORCOMM)	+= dwmac-motorcomm.o
+obj-$(CONFIG_DWMAC_BRCM)	+= dwmac-brcm.o
 stmmac-pci-objs:= stmmac_pci.o
-- 
2.43.0

