Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796983725;
	b=X6IBO5VTIjyaTWvlf8+Hhk9zSRBSUYvI0wl4eOAC/+0Ch52ItsqDD3BaDQ4oANhyP0zg
	 052O15uoa+9rGzpZCZxx2yw++s6S+n3CwE2Z/LUIT74HXMbWrL68eDkcaPeUllROq/pRN
	 4wEBetZof3Klc1+BdUNA9UnfSKBGPILNEBua2o/sruSqBhsnSzTriFiUVuL/9NXcpEZJJ
	 BYuGPTevw8qZYToCGVzSjzI2lDUuHHUMfrj6+r06HlOHkuaMIkQFMLohLEDo6Koz9SUBC
	 1mMj1zxnhGZ/umZFMelZJtkJnW6WFOB4sxN4jqjRO9MihY/3efodFTnKtgyOChI0BoQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796983725;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:Date:From:
	 To:Cc:Subject:Message-ID:References:MIME-Version:Content-Type:
	 Content-Disposition:In-Reply-To:X-Proofpoint-Spam-Details-Enc:
	 X-Authority-Analysis:X-Proofpoint-ORIG-GUID:X-Proofpoint-GUID:
	 X-Proofpoint-Spam-Info:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=pe6sRjDI/epISChA70HzII3CYihPqBwK8KmNOoSg4rU=;
	b=Gg9bYrCyfomt5qv99GyLsVwGGJ2+xylR0RkiV97phodLGXXAayTggSTRD4r2gOfELUkB
	 58pjGfdxW6j2M6kUGwXBHrTgyqE3O660pdxsZ7MaAgxR2QGnNQ1ccYyifW7DJQn5gMipU
	 GO1Xl1Df4puxuL/ZjDjGL/Y3rrc8LVy5pkAtrbTUD2mqIqGKWRgjaMhXo28+PFr9l+LRE
	 wD6pUk8obJ62Uuc9/Ho1WIchrzURIGSNmlFsOo5e9szKJ2RAhxO2XlunCZf67cj48hcIh
	 z05XTqExz0epKtrOsEjy5as1Z4Gkf8bEBlGlRoSyaizvcOI06Vd+i6UVtDe8dQamEsw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=HyTvZEc7;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=XVj+XTvF;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 712BA606A335
	for <bpf@vger.kernel.org>; Fri, 11 Dec 2026 10:08:45 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 712BA606A335
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=HyTvZEc7;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=XVj+XTvF
Received: from pps.filterd (m0279872.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BB8pSMd2956576
	for <bpf@vger.kernel.org>; Fri, 11 Dec 2026 10:08:44 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-type:date:from:in-reply-to:message-id:mime-version
	:references:subject:to; s=qcppdkim1; bh=pe6sRjDI/epISChA70HzII3C
	YihPqBwK8KmNOoSg4rU=; b=HyTvZEc79fSlPMrkFkq1UUgEVppWbKzY2EhtuXH3
	fmtgob6eWvfWrQHWctJHn+izIQZdEiT0fnPvS/U6IkXmrvrEkbYEtYKa5m3enXqG
	haoCW9+Qf7473tCOGLP8czljnkEJe5ZsS28LGDcbP09vc2lSLrPHtfaPXYzRV5zD
	H/OVi6ziinKTk3H0N0sLFcuHrTNG8kcoBwzpvucwtihnRIaVc1xka+gRSShFlYYH
	lg80Z02oRIQkMBZ4SzuXsiZTzmRTK36W9kl78NEVFQbDBIMPA7WdoL/J8Zl3u7Ll
	1YKvpX3FiUOBRlfezxoDSegSADaop/8WGcPGGKSw94AJbQ==
Received: from mail-qt1-f198.google.com (mail-qt1-f198.google.com [209.85.160.198])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jg3hw2gxb-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <bpf@vger.kernel.org>; Fri, 11 Dec 2026 10:08:44 +0000 (GMT)
Received: by mail-qt1-f198.google.com with SMTP id d75a77b69052e-55e6eed6e76so20040301cf.1
        for <bpf@vger.kernel.org>; Fri, 11 Dec 2026 02:08:44 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796983723; x=1797588523; darn=vger.kernel.org;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=pe6sRjDI/epISChA70HzII3CYihPqBwK8KmNOoSg4rU=;
        b=XVj+XTvF+mSWg/kNLLTvzJBoKvjWHiFnxsADb0QAKM3hZ0p+V1f1B6IxTCqiZq16Si
         NSehzeNJ8NFckNX1THDCaFlb4SjRIxhQQGhqwKm4gI0Lo+XesyWjmEhN3EVm8MzDXr/B
         qGWiNc37/651inN75sNrjzN8qbDYcfjoil35XOhZiOyqxU4+dzGP7J4Q5mkS2PBbGk1I
         gQuVmmASMClPlXZ1DwAFve38VTplShSIhg1gkuH7PuJWiV6ujVyn2XNCE8GBbHb4sLIl
         0CC5f1Y6LctqG+fDLXf6jJKRqZCL3OUfgBMumX+L5PuqvNkvbYkzF+UoRhu5ARNLV1HU
         D3Hw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796983723; x=1797588523;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=pe6sRjDI/epISChA70HzII3CYihPqBwK8KmNOoSg4rU=;
        b=LQJe0jj6MWxasRHE02ap9gLeD9zuiAcwdK79Z2ZJYIIH6YuNVRIs6q3Mg02C2ukbKh
         1mqEx0t41F3cPhZKJCQf1l8r5bi7jwdLWO8BIwLckVDRpPsbm+Q6fNyYwncfJ4kef1gw
         gMyR6JraA7vRf2l6BQQA0DadWtt3yWhty+1gdB6GpuwFY7S25nAusmQTyZOZH/uo1tRM
         w0yKYZQ2wBx/0qLBGFM7FP9xi0rNvYQhLfsJrRoQETi14BFSDJlgP/0H1u7pf95Es1oa
         dgM3cFhYSpiLpdcCLw8B3Xt/LDc/8S6XZQK9rjdKsAX4WigQMoOCGPwKUPOeeop/4Uwx
         dXUQ==
X-Forwarded-Encrypted: i=1; AL+hErF6HE3xTE8/mW75Y+dFn39iBXcfOjqC9T9U98VQtfaAOovnTTbm+9K+NkI6KtVfbbak1aQ=@vger.kernel.org
X-Gm-Message-State: APuU4Z8YLlhJFWzSPjKasP7Q2TRImqZ12o8c9nHIysp3z0KPOnlQafRO
	HdJKthqg1iWW/xnpMcIQCWCSWYljY2A5Y2YIJKHkAXrPF2sMtOXNxt+v5YMpUwSqxYEJoBdELOm
	dlOz+VQtFUlSnkFvdFbtLh/3/ROJfNanbkF9BfTFbU/DFHmpZ/eCFLes=
X-Gm-Gg: AZFdTZe/CVgXsXypAjx0tBArECWWTesUT963QSHmFLWpm/gPb5s9wW07oKWcXZk4EjH
	MqaArFl+J/BAJ10ArVdICur91Js7zaralG1woIYkvoVkpGI7I0PHC39hasEkTkjvO+gvLCgEzqF
	ajW55KiDrk60GyrJLk3ej54K9P+Y7QSwoCXSQSh2hqnNKFlv3XwJ8Sp6aKjQUT70aq8mw8Y7WCN
	L4H6DWnaBKtqWfD08zkZDfZXOg+nff8dX0GSvokQ6F+5l+fWJDdeC4j0bpJ5TbMNEDBWNVnHMt7
	tVsdLvMZ/2BTFB7bXeHv+BPvyBdgeQxZHIJggaaZmU9fjQu/vd5NUjINz1jygg9FOty48U+Xh86
	v02UWA+7/x5pbcUByiQJmoAllrrRRnvXc7EdySw8Veb/rBLcQFSy2TiF2ZdVn02w=
X-Received: by 2002:a05:622a:14ca:b0:533:2717:6221 with SMTP id d75a77b69052e-55e990caafemr40228721cf.31.1796983723212;
        Fri, 11 Dec 2026 02:08:43 -0800 (PST)
X-Received: by 2002:a05:622a:14ca:b0:533:2717:6221 with SMTP id d75a77b69052e-55e990caafemr40226831cf.31.1796983720691;
        Fri, 11 Dec 2026 02:08:40 -0800 (PST)
Received: from localhost ([130.25.105.85])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4e3430ba3eesm4279135f8f.59.2026.12.11.02.08.39
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 11 Dec 2026 02:08:39 -0800 (PST)
Date: Fri, 11 Dec 2026 11:08:39 +0100
From: Lorenzo Bianconi <lorenzo.bianconi@oss.qualcomm.com>
To: Willem de Bruijn <willemb@google.com>
Cc: netdev-bot+sashiko@kernel.org, maxime.chevallier@bootlin.com,
        andrew+netdev@lunn.ch, davem@davemloft.net, edumazet@kernel.org,
        kuba@kernel.org, pabeni@redhat.com, mcoquelin.stm32@gmail.com,
        alexandre.torgue@foss.st.com, ast@kernel.org, daniel@iogearbox.net,
        hawk@kernel.org, john.fastabend@gmail.com, sdf@fomichev.me,
        Jose.Abreu@synopsys.com, boon.leong.ong@intel.com, horms@kernel.org,
        andrii@kernel.org, eddyz87@gmail.com, memxor@gmail.com,
        martin.lau@linux.dev, song@kernel.org, yonghong.song@linux.dev,
        jolsa@kernel.org, emil@etsalapatis.com, ihor.solodrai@linux.dev,
        matthew.gerlach@altera.com, boon.khai.ng@altera.com,
        linux@armlinux.org.uk, netdev@vger.kernel.org,
        linux-arm-kernel@lists.infradead.org, bpf@vger.kernel.org,
        nb@tipi-net.de
Subject: Re: [PATCH net-next v14 2/5] net: stmmac: remove software VLAN tag
 stripping
Message-ID: <axvLp_R1ei3NOT54@lore-desk>
References: <20261204-stmmac-rx-mb-v14-2-5506796fd39e@oss.qualcomm.com>
 <179646788129.3146.10432733850677593398@kernel.org>
 <axP6DyBA-92gZtO9@lore-desk>
 <axRK7-_y0UmjBOHL@lore-desk>
 <willemb.2a2b2b6b252@google.com>
X-Mailing-List: bpf@vger.kernel.org
List-Id: <bpf.vger.kernel.org>
List-Post: <mailto:bpf@vger.kernel.org>
List-Help: <mailto:bpf+help@vger.kernel.org>
List-Subscribe: <mailto:bpf+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:bpf+unsubscribe@vger.kernel.org>
List-Owner: <mailto:bpf+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: multipart/signed; micalg=pgp-sha512;
	protocol="application/pgp-signature"; boundary="UooJ++c47gKPGY+I"
Content-Disposition: inline
In-Reply-To: <willemb.2a2b2b6b252@google.com>
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjExMDA0MCBTYWx0ZWRfX2okiii8oKkhS
 t6sH20sW7EQnEXZ1A3wOMekiyxL3Q9dCzV8t5Erw+4fM/gQITH+7s71uJJN8l4vzUEGOwqmRaxY
 NeRlhfHK0EjU6J6X4bwVaUgSoyDkc7Mtc+TogBSrG2JEkgNjxYoz4F/p4isAC4eGz+IK24h1UZe
 IyQnB4fttoceCAKi+Hnmnh80ykJ2wyJH3XvUUZ80Sv+iOFX11/BnyDjF85rSXWYy5GoISD4o0EF
 kEfik7+JOBPNS+8uLQr2v7pOLcSr78mlAB3LHlcH8yTLBccXxCWCmnFGM9c29nGerWemDR2dUgk
 FSOsU7IPVoYa3HuB21lxT0LfDNsHV0rm4yH+qkU38ORwtHqUPg8+SRYSY+bJhGq/lxpP1uNhhq0
 fjEKZj6MYpwf6r/sKgvk6aBw2TmqdkkJYsinoUIgXPcAg1l+f/CedplFm2RQNuqeEiOD0rpF9of
 0wFY6UhkHj6lStyu+Rw==
X-Authority-Analysis: v=2.4 cv=ecCo7LEH c=1 sm=1 tr=0 ts=6b1bcbac cx=c_pps
 a=mPf7EqFMSY9/WdsSgAYMbA==:117 a=RcFDq6c+avmIvxkL9iwlxA==:17
 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=u7WPNUs3qKkmUXheDGA7:22 a=yx91gb_oNiZeI1HMLzn7:22 a=VwQbUJbxAAAA:8
 a=EUspDBNiAAAA:8 a=jxcYfy2Nw86jvy2mg54A:9 a=wPNLvfGTeEIA:10
 a=5IwsC2xBuVf3wg2685cA:9 a=dawVfQjAaf238kedN5IG:22
X-Proofpoint-ORIG-GUID: aLxZI-qVqBjvMXIpA-51Ro-Ii56G6v5B
X-Proofpoint-GUID: aLxZI-qVqBjvMXIpA-51Ro-Ii56G6v5B
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjExMDA0MCBTYWx0ZWRfX1ZKOSIuVx+kI
 +1RT9PjBD4i2+cmZtDaTixwiXUORr4estOk3xYFWokFFrfcUIExKj5yTG9VeU75vSdzBPkUvSB/
 a3Sf0yekR4AOcRSVQEz27SiZ9Io229M=
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-11_03,2026-12-09_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 lowpriorityscore=0 impostorscore=0 bulkscore=0 clxscore=1015 spamscore=0
 malwarescore=0 priorityscore=1501 phishscore=0 adultscore=0 suspectscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612110040

--UooJ++c47gKPGY+I
Content-Type: text/plain; charset=iso-8859-1
Content-Disposition: inline
Content-Transfer-Encoding: quoted-printable

On Dec 10, Willem de Bruijn wrote:
> Lorenzo Bianconi wrote:
> > On Dec 05, Lorenzo Bianconi wrote:
> > > On Dec 05, netdev-bot+sashiko@kernel.org wrote:
> > > > Thank you for your contribution! Sashiko AI review found 1 potential
> > > > issue(s) to consider.
> > > >=20
> > > > Critical: 0 =B7 High: 0 =B7 Medium: 1 =B7 Low: 0
> > > >=20
> > > > If you believe none of the issues are legitimate, please reply to e=
ach
> > > > issue of Medium severity or higher and explain why the AI is wrong.
> > > > If any of them are legitimate and you plan to respin, please let pa=
tchwork
> > > > know by including "pw-bot: cr" as a separate line at the end of you=
r reply
> > > > (one such reply per series is enough).
> > > >=20
> > > > - [Medium] With this patch, the PHY is allowed to stop RXC in LPI on
> > > >   dwmac100/dwmac1000 and on DWXLGMAC builds that have no vlhash/vli=
ns.
> > > >=20
> > > > --
> > > >=20
> > > > net: stmmac: remove software VLAN tag stripping
> > > >=20
> > > > This removes the software VLAN stripping fallback in stmmac_rx_vlan=
().
> > > > stmmac_has_ip_ethertype() is reworked so it still recognises IPv4/I=
Pv6
> > > > behind a single in-payload C-tag on RX. NETIF_F_HW_VLAN_CTAG_RX and
> > > > NETIF_F_HW_VLAN_STAG_RX are now advertised only on cores that actua=
lly
> > > > provide hardware RX VLAN offload.
> > > >=20
> > > > > diff --git a/drivers/net/ethernet/stmicro/stmmac/stmmac_main.c b/=
drivers/net/ethernet/stmicro/stmmac/stmmac_main.c
> > > > > index b3524d46863da..c429cb9e1ccbe 100644
> > > > > --- a/drivers/net/ethernet/stmicro/stmmac/stmmac_main.c
> > > > > +++ b/drivers/net/ethernet/stmicro/stmmac/stmmac_main.c
> > > >=20
> > > > [ ... ]
> > > >=20
> > > > > @@ -8282,15 +8255,15 @@ static int __stmmac_dvr_probe(struct devi=
ce *device,
> > > > >  	ndev->features |=3D ndev->hw_features | NETIF_F_HIGHDMA;
> > > > >  	ndev->watchdog_timeo =3D msecs_to_jiffies(watchdog);
> > > > >  #ifdef STMMAC_VLAN_TAG_USED
> > > > > -	/* Both mac100 and gmac support receive VLAN tag detection */
> > > > > -	ndev->features |=3D NETIF_F_HW_VLAN_CTAG_RX;
> > > > > -	if (priv->plat->core_type =3D=3D DWMAC_CORE_XGMAC)
> > > > > -		ndev->features |=3D NETIF_F_HW_VLAN_STAG_RX;
> > > > > -
> > > > > -	if (dwmac_is_xmac(priv->plat->core_type)) {
> > > > > +	if (stmmac_rx_8021q_offload(priv)) {
> > > > > +		ndev->features |=3D NETIF_F_HW_VLAN_CTAG_RX;
> > > > >  		ndev->hw_features |=3D NETIF_F_HW_VLAN_CTAG_RX;
> > > > >  		priv->hw->hw_vlan_en =3D true;
> > > > >  	}
> > > > > +
> > > > > +	if (stmmac_rx_8021ad_offload(priv))
> > > > > +		ndev->features |=3D NETIF_F_HW_VLAN_STAG_RX;
> > > > > +
> > > >=20
> > > > [Severity: Medium]
> > > > Can this change let the PHY stop RXC in LPI on cores where it never=
 could
> > > > before, with CONFIG_VLAN_8021Q=3Dy?
> > > >=20
> > > > Before this patch, NETIF_F_HW_VLAN_CTAG_RX was set on every core. N=
ow
> > > > dwmac100/dwmac1000 have no .vlan ops, and dwxlgmac2_vlan_ops has no
> > > > .rx_hw_vlan. On those cores without vlhash/vlins, NETIF_F_VLAN_FEAT=
URES
> > > > is therefore empty by the time stmmac_phylink_setup() runs:
> > > >=20
> > > > stmmac_phylink_setup() {
> > > >     ...
> > > > 	if (!(priv->plat->flags & STMMAC_FLAG_RX_CLK_RUNS_IN_LPI) &&
> > > > 	    !(priv->dev->features & NETIF_F_VLAN_FEATURES))
> > > > 		config->eee_rx_clk_stop_enable =3D true;
> > > >     ...
> > > > }
> > > >=20
> > > > Because of that, RX clock stop is now on by default for dwmac1000 w=
ith EEE
> > > > and for DWXLGMAC without vlhash/vlins.
> > > >=20
> > > > stmmac_set_rx_mode() still writes the MAC address, hash and frame f=
ilter
> > > > registers through stmmac_set_filter() with BH disabled. It does not=
 call
> > > > phylink_rx_clk_stop_block():
> > > >=20
> > > >  *  FIXME: This may need RXC to be running, but it may be called wi=
th BH
> > > >  *  disabled, which means we can't call phylink_rx_clk_stop*().
> > > >  */
> > > > static void stmmac_set_rx_mode(struct net_device *dev)
> > > >=20
> > > > If a multicast join, unicast address change or promisc toggle arriv=
es
> > > > while the link is idle in LPI and RXC is stopped, can the hardware =
filter
> > > > end up out of sync with the software lists? One example is a missed=
 IPv6
> > > > solicited-node multicast address, which would break ND until the ne=
xt
> > > > set_rx_mode call.
> > > >=20
> > > > The commit message acknowledges this window and says a dedicated
> > > > follow-up will fix it. That follow-up does not seem to be part of t=
his
> > > > series. At the last commit of the series ("net: stmmac: rework stmm=
ac_rx
> > > > to support XDP rx multi-buff"), stmmac_phylink_setup() still uses t=
he
> > > > same NETIF_F_VLAN_FEATURES gate.
> > > >=20
> > > > The patch also carries "Fixes: 534df0c1724b", so stable could pick =
it up
> > > > without the decoupling change. Could eee_rx_clk_stop_enable be deco=
upled
> > > > from NETIF_F_VLAN_FEATURES before this patch, or in the same series?
> > >=20
> > > As previously pointed out this issue is not introduced by this patch
> > > (CONFIG_VLAN_8021Q=3Dn) so I think it should be fixed with a dedicate=
d patch.
> >=20
> > I posted a dedicated fix for this issue here:
> > https://lore.kernel.org/netdev/20261205-stmmac-keep-rxc-running-v1-1-35=
f8cb71cb98@oss.qualcomm.com/T/#u
>=20
> On standard kernels where CONFIG_VLAN_8021Q=3Dy or =3Dm (STMMAC_VLAN_TAG_=
USED
> defined in common.h:20-21), __stmmac_dvr_probe() previously set
> NETIF_F_HW_VLAN_CTAG_RX unconditionally on every core. Because
> NETIF_F_VLAN_FEATURES includes NETIF_F_HW_VLAN_CTAG_RX, stmmac_phylink_se=
tup()
> (stmmac_main.c:1424-1426) kept config->eee_rx_clk_stop_enable =3D=3D fals=
e on all
> cores.
>=20
> With this patch, DWMAC_CORE_GMAC (dwmac1000: hwif.c has .vlan =3D NULL,
> dwmac1000_dma.c supports dma_cap->eee at line 237, and neither vlhash nor
> vlins is ever set on dwmac1000) and DWXLGMAC without vlhash/vlins
> (dwxlgmac2_vlan_ops has no .rx_hw_vlan) now have an empty
> NETIF_F_VLAN_FEATURES mask even under CONFIG_VLAN_8021Q=3Dy/m. This patch
> therefore actively flips eee_rx_clk_stop_enable from false to true by def=
ault
> on those platforms.
>=20
> Patch 1/5 in this very series exists because Patch 2/5 newly exposes RXC
> clock-stop failures on default configs, yet stmmac_set_rx_mode() (running=
 in
> BH-disabled context without phylink_rx_clk_stop_block()) is left broken u=
ntil
> a separate, unmerged follow-up. The linked 2026-12-05 patch was supersede=
d by
> PW #1234181 ("net: stmmac: preliminary RXC gating fixes", still new/unmer=
ged
> on net-next), which converts to ndo_set_rx_mode_async() and wraps VLAN op=
s but
> still leaves EST/PTP unaddressed and does not decouple eee_rx_clk_stop_en=
able
> from NETIF_F_VLAN_FEATURES.
>=20
> Additionally, carrying "Fixes: 534df0c1724b" invites stable backports of =
this
> commit without PW #1234181, which would regress default CONFIG_VLAN_8021Q=
=3Dy/m
> kernels on stable branches as well. Either land/order the RXC gating fix
> (PW #1234181 or decoupling eee_rx_clk_stop_enable) before this patch and =
keep
> the Fixes: backport safe, or avoid enabling eee_rx_clk_stop_enable until =
the
> atomic register accesses are fixed.
>=20
> (^ bot analysis, obv.)

ack, I will fix it in v15.

Regards,
Lorenzo

--UooJ++c47gKPGY+I
Content-Type: application/pgp-signature; name=signature.asc

-----BEGIN PGP SIGNATURE-----

iHUEABYKAB0WIQTquNwa3Txd3rGGn7Y6cBh0uS2trAUCaxvLpwAKCRA6cBh0uS2t
rJGJAQCWfV6/oyS+M6D+ROghxGpc7oOlidSQIHnV4xx1oxDi4QD+Lvw+4ZM8bO7R
AlRVK6Xv4LRKJPfmznB8ZFgYTEAiOwo=
=lSB9
-----END PGP SIGNATURE-----

--UooJ++c47gKPGY+I--
