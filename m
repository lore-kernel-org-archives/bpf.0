Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=192.19.144.205
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797558979;
	b=z4Twak9Uof/fCWtLu6ZwRxq3Wmch1/jW2rsbAPVQ60SzowHhptxyiiO3Dv+cOwToGq7I
	 2D9P6XttkivqKTrjg5Kvyay7JWMjFAZkYfiUkzQHB0xDNmgxyTmJpn3j9aDlHPuowjJgZ
	 mJKCa7PuZsSWdOeU7KbMG2YgGyjIx1z3cLYF72JEze4HgQd0Pvl/XpsmSGHUEakV6Pb2q
	 j7bO2Izd63TTPHJZJt9YnnaN10mfF5GzDkftJO1LFmRLbJ7ajNdPX1HF2ppU1HPzqlhOk
	 CBUg5EM+yWBBHHIkl00s1qceFPE9ALH1cRMjg1ty2CCESLw2qXNloJLZRO4PyupphEg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797558979;
	h=DMARC-Filter:Received:DKIM-Filter:DKIM-Signature:Received:From:To:Cc:
	 Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=hfSZNTTzozt9+cPHWP1wPoKolDOUejtBzErqQ65GZU0=;
	b=tpnXhFSIVukBokJnqwCHBNTMjwV5H4hol7tJOr4+xSMhTORKGS8m2jJiEpf/m6DcoTFU
	 CgXBKi8covqae9ya5pOgp/4v9JLtnjBBTRZqKHCVyMJ0cSdhs5x6MEB2XdIWtE4m/zKSU
	 VRdp5qsjDpKe/4z0J+5xrkgJ2WxTF1vcCVnzsFyQtVglkSG3vPmkH+GXdR2Gtt/dwKo/C
	 8DUBV+bgPhNbClm35uAwasUAeyzwh1h9Sc+XJqOB6SBC0zeBPjM9ygVMPsANlA3CeBKSQ
	 frBJggbJK4OngtdRmpE0ahiwk4lhNrIUG1buSnnVn8Alw4cGXcNmeDkSKuGvPfn+GWQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=broadcom.com;
	spf=fail smtp.mailfrom=broadcom.com;
	dkim=pass header.d=broadcom.com header.i=@broadcom.com header.a=rsa-sha256 header.s=dkimrelay header.b=V265Ld3u;
	arc=none smtp.remote-ip=192.19.144.205
Received: from relay.smtp-ext.broadcom.com (relay.smtp-ext.broadcom.com [192.19.144.205])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 99D64606A6AE;
	Fri, 18 Dec 2026 01:56:12 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 99D64606A6AE
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=broadcom.com
Authentication-Results: smtp.subspace.kernel.org; spf=fail smtp.mailfrom=broadcom.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=broadcom.com header.i=@broadcom.com header.a=rsa-sha256 header.s=dkimrelay header.b=V265Ld3u
Received: from mail-lvn-it-01.broadcom.com (mail-lvn-it-01.lvn.broadcom.net [10.36.132.253])
	by relay.smtp-ext.broadcom.com (Postfix) with ESMTP id 39AA7C003E1E;
	Thu, 17 Dec 2026 17:56:06 -0800 (PST)
DKIM-Filter: OpenDKIM Filter v2.11.0 relay.smtp-ext.broadcom.com 39AA7C003E1E
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple; d=broadcom.com;
	s=dkimrelay; t=1797558966;
	bh=F9i7NV/rY7SoAbgm3jQ2LL3O+rb4aAdfPs4PeBEwf4I=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References:From;
	b=V265Ld3u2WMHKewmeb63BRT2/Za6pA4DdTq0+sPdFyOkbg1MH4sN0r1RLuQ75iOBi
	 eYaUz5AozZTBhQIzaFue0lIMNguxO5th7WXJ1I3zu+lXa2CV2/8BWgGTCOCfrqTVxi
	 yrHzEYk7VmVEpFd9rcwQ0BWqqKgI9urCq/S9CCDk=
Received: from lvnvdb8054.lvn.broadcom.net (lvnvdb8054.lvn.broadcom.net [10.17.214.29])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature RSA-PSS (2048 bits) server-digest SHA256)
	(No client certificate requested)
	by mail-lvn-it-01.broadcom.com (Postfix) with ESMTPSA id E534AA8C;
	Thu, 17 Dec 2026 17:56:05 -0800 (PST)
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
Subject: [PATCH net-next v10 2/4] net: stmmac: Integrate dw25gmac into hwif handling
Date: Thu, 17 Dec 2026 17:55:58 -0800
Message-ID: <20261218015600.162555-3-jitendra.vegiraju@broadcom.com>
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

Integrate dw25gmac support into stmmac hardware interface handling.
Added a new entry to the stmmac_hw table in hwif.c.
To deal with early adopter version of DW25GMAC IP which doesn't report new
dev_id, added the ability to override dev_id field in the glue driver's
setup function to match DW25MAC dev_id allocated in general release.

Signed-off-by: Jitendra Vegiraju <jitendra.vegiraju@broadcom.com>
---
 drivers/net/ethernet/stmicro/stmmac/hwif.c | 26 ++++++++++++++++++++--
 1 file changed, 24 insertions(+), 2 deletions(-)

diff --git a/drivers/net/ethernet/stmicro/stmmac/hwif.c b/drivers/net/ethernet/stmicro/stmmac/hwif.c
index 8d26b43ab2a6..f381fdb1e58a 100644
--- a/drivers/net/ethernet/stmicro/stmmac/hwif.c
+++ b/drivers/net/ethernet/stmicro/stmmac/hwif.c
@@ -287,6 +287,27 @@ static const struct stmmac_hwif_entry {
 		.mmc = &dwxgmac_mmc_ops,
 		.est = &dwmac510_est_ops,
 		.setup = dwxlgmac2_setup,
+	}, {
+		.core_type = DWMAC_CORE_XGMAC,
+		.min_id = DW25GMAC_CORE_4_00,
+		.dev_id = DW25GMAC_ID,
+		.regs = {
+			.ptp_off = PTP_XGMAC_OFFSET,
+			.mmc_off = MMC_XGMAC_OFFSET,
+			.est_off = EST_XGMAC_OFFSET,
+		},
+		.desc = &dwxgmac210_desc_ops,
+		.dma = &dw25gmac400_dma_ops,
+		.mac = &dwxgmac210_ops,
+		.vlan = &dwxgmac210_vlan_ops,
+		.hwtimestamp = &stmmac_ptp,
+		.ptp = &stmmac_ptp_clock_ops,
+		.mode = NULL,
+		.tc = &dwmac510_tc_ops,
+		.mmc = &dwxgmac_mmc_ops,
+		.est = &dwmac510_est_ops,
+		.setup = dw25gmac_setup,
+		.quirks = NULL,
 	},
 };
 
@@ -327,6 +348,7 @@ int stmmac_hwif_init(struct stmmac_priv *priv)
 
 	/* Save ID for later use */
 	priv->synopsys_id = version.snpsver;
+	priv->dev_id = version.dev_id;
 
 	mac = devm_kzalloc_obj(priv->device, *mac);
 	if (!mac)
@@ -345,8 +367,8 @@ int stmmac_hwif_init(struct stmmac_priv *priv)
 
 	/* Fallback to generic HW */
 
-	/* Use synopsys_id var because some setups can override this */
-	entry = stmmac_hwif_find(core_type, priv->synopsys_id, version.dev_id);
+	/* Use ID fields from priv because some setups can override these fields */
+	entry = stmmac_hwif_find(core_type, priv->synopsys_id, priv->dev_id);
 	if (!entry) {
 		dev_err(priv->device,
 			"Failed to find HW IF (id=0x%x, gmac=%d/%d)\n",
-- 
2.43.0

