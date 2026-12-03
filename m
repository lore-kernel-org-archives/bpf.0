Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=67.231.153.30
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796319752;
	b=5ft2Tasmbo4vNg+mA47Zqz+8pjXk/fBEp2N7uQtkBsivYYD55bHQF1/vgrvYU6fkdNMM
	 MkibWAvRhET4rB82yxMhUWco+R+wIvmzqEUFDnw6dTwohoWllTX5D63HgEXI/KneBolGa
	 B2PPeYmeVTrN5DH7FWPbXYfScy0ix8dEegfF2jRRG2lEvxBxiQkK8qQUeFqKO9uJ1zZM5
	 zPEwmq3DTsDOXWG4wRkdeUdRfXw0iLaEqoFrof1i1pd0HJqnTvbvRV3E/JdiHZCfM11Ew
	 eRnp3QtYdzgySwRwtnr1mQ8ITr913Uxz/edtFxGtpp2df1WsreZJnA8EykWLW8DjBdw==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796319752;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 X-Google-DKIM-Signature:X-Forwarded-Encrypted:X-Gm-Message-State:
	 X-Gm-Gg:X-Received:X-Received:MIME-Version:References:In-Reply-To:
	 From:Date:X-Gm-Features:Message-ID:Subject:To:Cc:Content-Type:
	 X-Proofpoint-Spam-Info:X-Proofpoint-Spam-Details-Enc:
	 X-Authority-Analysis:X-Proofpoint-GUID:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-Virus-Version;
	bh=/JYjsgtB8L8sTmM+nxuhNhEUFTZhdx6oQtDqNulpcz0=;
	b=pnk6zBjIgNYtez8Rsse03m6ecotcf1+Un3p2V/jRPMQZzU0Ip+bZ1oIl6aqKAcsGBFGr
	 wZU9pFc8Rk1+fCpnbrBBhOPi4zdAMYjE2bySMWfq6Y6TGYQj/cqxVVTqNT7uh5Hu6dyhT
	 6EcMF+0y61FjyG7VcgViWeGR2jVYJCAYE0i0+c2lI96l3Sa2nKgpuGZl2yYC/+nU7jr7p
	 zTvBzreyMLrg+diigburA8N7AB3ReRpLL4nCiOt9ZwqkSWxTRy2dvLcYHgEIsLI3MU5Vv
	 xGs3hLEh0+nagCAeU0QmEBFLg3pQcIcqdbDtl45fXXksoeCgJ+Vij6mrmFDSLzAK0Tw==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=meta.com;
	spf=pass smtp.mailfrom=meta.com;
	dkim=pass header.d=meta.com header.i=@meta.com header.a=rsa-sha256 header.s=pps82601-s2048-2026-q3 header.b=OSYttEht;
	arc=pass header.oldest-pass=0 smtp.remote-ip=67.231.153.30
Received: from mx0b-00082601.pphosted.com (mx0b-00082601.pphosted.com [67.231.153.30])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7BE61606A681
	for <bpf@vger.kernel.org>; Thu,  3 Dec 2026 17:42:31 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 7BE61606A681
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=meta.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=meta.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=meta.com header.i=@meta.com header.a=rsa-sha256 header.s=pps82601-s2048-2026-q3 header.b=OSYttEht
Received: from pps.filterd (m0528006.ppops.net [127.0.0.1])
	by mx0a-00082601.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B3FosSe431698
	for <bpf@vger.kernel.org>; Thu, 3 Dec 2026 09:42:30 -0800
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=meta.com; h=cc
	:content-type:date:from:in-reply-to:message-id:mime-version
	:references:subject:to; s=pps82601-s2048-2026-q3; bh=/JYjsgtB8L8
	sTmM+nxuhNhEUFTZhdx6oQtDqNulpcz0=; b=OSYttEhtPBu+0mORXboLe/VwYbN
	DXE6yw7xO8D9/ddb70i1grk7tH6mzYfiQ3jWN/kehVOJgY4QsXwsrwi+KFLmZAoJ
	TPINRS/uwO6ilgmp8AzTkMXCZv2rGzWzhTtvbVhoDCOJB7HWEY74ZcmVZXYNYZak
	FW30EKI8fEEWtqu85JCF2TJNv/7r1/ynC3+KFD6fc8DkFjBxEQ9eh/xBzQrbvpZN
	Og/Qph0xSmXkK48lkI+9U4cIQimyijOz681rDG5FzRUpKF+eGeFYfg8lpg30aT19
	aRunnNga3Lb75+4EmYVziv0vxsIhIchAzOsf2l5EHqZfoh1zxvCiQomN65g==
Received: from mail-pl1-f197.google.com (mail-pl1-f197.google.com [209.85.214.197])
	by mx0a-00082601.pphosted.com (PPS) with ESMTPS id 4jb4crkfh7-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <bpf@vger.kernel.org>; Thu, 03 Dec 2026 09:42:30 -0800 (PST)
Received: by mail-pl1-f197.google.com with SMTP id d9443c01a7336-2f0578f1d51so1436305ad.3
        for <bpf@vger.kernel.org>; Thu, 03 Dec 2026 09:42:30 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796319749; cv=none;
        d=google.com; s=arc-20260327;
        b=g+tGw0htTT/dytvplo4Fhh+hPBP26L13z5cZhkuyMNfpKXF9PcdpDWkPLHA3WbdNX4
         ARZCDjuoazfOgNTs3y0T0z/y+bths9vPTb8h9YxwtqdPmDj+TsvXp8vhyfpVDi9n2yau
         K406RCeWeDO+00CUDo7mmI2nzBS+QoLtqN/wo7v7C/rVoMSCuSYhO78AFtDT9QtQG0h9
         bYS/QLMgcOV/tI2gr9itV/zgcWaecv7flwPVaIasfUicF6z+RPRMJkI5H2h33K53oS4c
         GLAI27Z3bX7Q9mknlJFW0xrztax3LO9Odlo9K8MxCHSE7Fo5RakO8ZJOQbmHgI506nH+
         74Fg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=cc:to:subject:message-id:date:from:in-reply-to:references
         :mime-version;
        bh=/JYjsgtB8L8sTmM+nxuhNhEUFTZhdx6oQtDqNulpcz0=;
        fh=jWDBAUidSHkUtYGmsxsWKvyBLh7uNgfCQOlaLRvSoKc=;
        b=p8XYNZhmroBVI7U9zHvbMeb6pFderxzGnfgv0+Wb1wEn3g/FmGx3gsu/wGEU3gkR+G
         zWqZB5FfiGDf5+FMI1uh239Zig/TKyV9VLwnI5nLFpXoIWdyd6R5odTKOCnpwQm3Ep/I
         rXN2+Q1huyoJz7UFehHTjvdm982h9PsQOo/wSjvUNa73iEN3HFNdbv39mZoP+sEkDwQO
         5y4msnBHSsqy6w2rITxxJuTwXWi33E1jRRv6bvUNDyaJTO8lKV8zpdvQhcaDgfNxC/RP
         YAHVdzlb1owlX/nOpGK8+eLV+OHw8pTt0bR+FzmlZ04+WxSPrtXZ/11d+wBXHOnbBvfn
         F0vQ==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796319749; x=1796924549;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=/JYjsgtB8L8sTmM+nxuhNhEUFTZhdx6oQtDqNulpcz0=;
        b=Bxt/Sppj6jubUsC5GuDWFOSK6Ace1KCQlMVchLRDAv9DXMaiRxO3Itycxwp5yx1yj7
         yK6Jw4vPOA0OOGxKpo/lE13He23gtNoBAZCEqmHmFS1sl6xXjIm0rF2gldmrYr9t9gQU
         z8tzuNwOuXnFGvYJuJlSzy9oM9ekQVfZpMCy42RgaGj2r6o4mU+n69JZ32vaRJwWd8lv
         Ynew5AAGg2zrVGz2JGETfTtW80hgBQd0H33SvQ05Q2Y3JFBUUlof1wkE6nzyGTaQ6MDS
         S5wnHe3ZH7Ox2pu+PBPfqHW4vO7DlimKKzY4v9M1YamKP/5pgCCmIgrXnGWsY5PQYrre
         oqsw==
X-Forwarded-Encrypted: i=1; AL+hErEvdvKgU/M2cL98yfJTMX2Yv31ia++ActrUdkaDBzAbm6DB+XPVR5CF3lUJvx2HUoIi/gc=@vger.kernel.org
X-Gm-Message-State: APuU4Z++8JzrFSNrXtB6UFHs9M1rTArAJQFs/urNuZmkeAEIRJ68Ba44
	jhkN6yCRVYME7RoE2WYU+H2lp5bPNOhX5TxgKktZNcftIUX1JmTx6wXzIiC+QVqcvRBa9bvYkjs
	hhwZ1t+cre6rCtsKE013g+5s5sboH+GRh05QbxIknvs1sA9DVroF388NS2/Ciba3qUbbKLA4xE1
	ffrFL0Oc+QzG+I5/rgn7vKTlUQq1M=
X-Gm-Gg: AZFdTZcAPxh1KlH6ImRR4wyjRaJZvZFWq440ox0+dhWXN048XFmGsqn2y6NP5oYxcxq
	66yxUXjHCZSPTUMb2f2bohh9u5qLEBgNg/kXiUIZHJXHWFqJN103cTHfE2cb0lqn+rhvp4b7WRH
	tPW6UCGusPrV6tngf3oG7HIox84bE1C43oefYkKuL6y8PepLTUxLMHM8gGdqoSwCuMIGXhNly/m
	hfFstNZLO3KE8mR0GZOHPZfdxznAJop
X-Received: by 2002:a17:902:dacb:b0:2f0:25ea:8fca with SMTP id d9443c01a7336-2f03f11e6f1mr512741805ad.26.1796319749227;
        Thu, 03 Dec 2026 09:42:29 -0800 (PST)
X-Received: by 2002:a17:902:dacb:b0:2f0:25ea:8fca with SMTP id
 d9443c01a7336-2f03f11e6f1mr512741315ad.26.1796319748735; Thu, 03 Dec 2026
 09:42:28 -0800 (PST)
X-Mailing-List: bpf@vger.kernel.org
List-Id: <bpf.vger.kernel.org>
List-Post: <mailto:bpf@vger.kernel.org>
List-Help: <mailto:bpf+help@vger.kernel.org>
List-Subscribe: <mailto:bpf+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:bpf+unsubscribe@vger.kernel.org>
List-Owner: <mailto:bpf+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261124221758.3230929-1-toddfreed@meta.com> <20261124221758.3230929-3-toddfreed@meta.com>
 <87h5h3irxp.fsf@all.your.base.are.belong.to.us>
In-Reply-To: <87h5h3irxp.fsf@all.your.base.are.belong.to.us>
From: Todd Bert Freed <toddfreed@meta.com>
Date: Thu, 3 Dec 2026 09:42:17 -0800
X-Gm-Features: Aa3M54q_g--J6H480WA3seYmeKulgHGLCW-V3VFuVVljCdWpjJ3roA5df2MOPsk
Message-ID: <CADh2yMxyiawg8M_2UhB7fgvEvtDZVkeRth8BfvTVO3EybyKbZQ@mail.gmail.com>
Subject: Re: [PATCH net-next v3 02/12] psp: take the psp nexthdr from the
 packet on encap
To: =?UTF-8?B?QmrDtnJuIFTDtnBlbA==?= <bjorn@kernel.org>
Cc: netdev@vger.kernel.org, "David S. Miller" <davem@davemloft.net>,
        Andrew Lunn <andrew+netdev@lunn.ch>,
        Boris Pismenny <borisp@nvidia.com>, Cosmin Ratiu <cratiu@nvidia.com>,
        Daniel Zahka <daniel.zahka@gmail.com>,
        Donald Hunter <donald.hunter@gmail.com>,
        Dragos Tatulea <dtatulea@nvidia.com>,
        Eric Dumazet <edumazet@kernel.org>, Jakub Kicinski <kuba@kernel.org>,
        Jamal Hadi Salim <jhs@mojatatu.com>, Jiri Pirko <jiri@resnulli.us>,
        Leon Romanovsky <leon@kernel.org>, linux-doc@vger.kernel.org,
        linux-kernel@vger.kernel.org, linux-kselftest@vger.kernel.org,
        linux-rdma@vger.kernel.org, Mark Bloch <mbloch@nvidia.com>,
        Paolo Abeni <pabeni@redhat.com>,
        Pedro Tammela <pctammela@mojatatu.com>,
        Saeed Mahameed <saeedm@nvidia.com>, Simon Horman <horms@kernel.org>,
        Tariq Toukan <tariqt@nvidia.com>, Wei Wang <weiwan@google.com>,
        Willem de Bruijn <willemdebruijn.kernel@gmail.com>,
        Kuniyuki Iwashima <kuniyu@google.com>, bpf@vger.kernel.org,
        =?UTF-8?B?QXNiasO4cm4gU2xvdGggVMO4bm5lc2Vu?= <ast@fiberby.net>,
        Qingfang Deng <qingfang.deng@linux.dev>,
        =?UTF-8?B?VG9rZSBIw7hpbGFuZC1Kw7hyZ2Vuc2Vu?= <toke@redhat.com>,
        Shuah Khan <shuah@kernel.org>, Jonathan Corbet <corbet@lwn.net>,
        Shuah Khan <skhan@linuxfoundation.org>,
        Randy Dunlap <rdunlap@infradead.org>,
        Matthieu Baerts <matttbe@kernel.org>, David Ahern <dsahern@kernel.org>,
        =?UTF-8?Q?Jonas_K=C3=B6ppeler?= <j.koeppeler@tu-berlin.de>,
        Hangbin Liu <hangbin.liu@linux.dev>
Content-Type: text/plain; charset="UTF-8"
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjAzMDA3MCBTYWx0ZWRfX6FEFL37lSAJO
 ZCyL4IFyJtEc6TGhgZUfTZD6lC6D05u9vjm+xuSkpCIClFZnr8SKY9a43RvPxaOwhPVhcuyY+rY
 cY4tgTr4cgi2JL4rQTyjkpuV83qgtR0=
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjAzMDA3MCBTYWx0ZWRfX4Y2MjrfOBAdJ
 gw6l7WM2dmrtUbTW8fCfyG59ICoyPit0hNrmiYfaRbOnKNORGVLBybPyhYVkFAau2j/2DhF9TGb
 xl/BG8bkIOGUkK9h485cHNJRplVDFDeR8+c7UVs4uwkPLC0xt/j/GdAobZ0uQFIx/kMEg+d1zkC
 MH8xvUm9rRFfu1/cADNSCOSuU54bKoBFC7Z0Hm9j0HVaaenXDf4JhnXG5hH9gysClHWZ+grTNOc
 TVDlRSricniNgteeK28z84Oy1VYFW1kSvtQYKZMwxwLg86QqdYCgXUboNbw4J19DNcx+8VYtTuU
 +4yzoV4bZzmabRnBNxXKRiDrKpUOb0AKTrRvA3M1AbdsqpudGKZdtT3BKZQofmhGb8jXIkvtBrK
 IfRnHYO0R4pSxx0vlDaPKYI6vM77hIaV62Zbo7pjKl7KYb7zkX1hTkmujQ7XV7ukUgJSZK56BtV
 dTNf9GdOuUzQK5NxqNw==
X-Authority-Analysis: v=2.4 cv=I7Dw19gg c=1 sm=1 tr=0 ts=6b11aa06 cx=c_pps
 a=cmESyDAEBpBGqyK7t0alAg==:117 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=7x6HtfJdh03M6CCDgxCd:22 a=kkcUborcUVj0H7zxAXTl:22
 a=auHeJtuZcnMSZ5U2OT8A:9 a=QEXdDO2ut3YA:10 a=1OuFwYUASf3TG4hYMiVC:22
X-Proofpoint-GUID: k7hB5vbGEG4-9iCPsE29m8o6lRMfQtpe
X-Proofpoint-ORIG-GUID: k7hB5vbGEG4-9iCPsE29m8o6lRMfQtpe
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-03_04,2026-12-03_04,2025-10-01_01

> > +     if ((skb_is_gso(skb) || skb->ip_summed == CHECKSUM_PARTIAL) &&
> > +         mlx5e_psp_is_offload(skb, netdev)) {
> > +             if (skb_is_gso(skb) &&
> > +                 !(skb_shinfo(skb)->gso_type &
> > +                   (SKB_GSO_TCPV4 | SKB_GSO_TCPV6)))
> > +                     features &= ~NETIF_F_GSO_MASK;
> > +             if (skb->ip_summed == CHECKSUM_PARTIAL &&
> > +                 !mlx5e_psp_l4_csum_ok(skb))
> > +                     features &= ~NETIF_F_CSUM_MASK;
> > +     }
>
> Hmm, that's a large check in the hotpath -- maybe it's cheap? So the
> cost for small UDP packets with Tx checksumming enabled and no PSP don't
> blow up.

It's cheap. For a packet without PSP, the block reads skb->ip_summed and
skb->decrypted without looking at the dst or the socket. Both are in
the same cacheline as skb->mac_header, and __dev_queue_xmit() calls
skb_reset_mac_header() at its start, which writes mac_header.

skb_is_gso() reads gso_size which was just used in
__netif_skb_features().

I measured this on CX7 with 64-byte UDP with Tx checksumming
(CHECKSUM_PARTIAL) and no PSP, with and without this series. No
measurable difference in PPS.

-Todd
