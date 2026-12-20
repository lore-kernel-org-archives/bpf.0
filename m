Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.170
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797728976;
	b=4wz1VP73pIUhVsB3SbaE1yEt/+OTfrAuy6PBZsa1HCiQIsb6Ee9pq7x7u9VfuPsLGypj
	 7SzejrhShACDrQg6WSlQCw/zrK2E4EBYX0oB2pTqsqgTQWSTRfOnKHngswBJbJ9Ezl50t
	 bUIaGNISHe/6rO0yUGksfveyRVzgL09n6LraK7r4VKGdikQLAUs2yWWZi5musBCVps+d2
	 pJ+3xM92TToxOSFcmdr5+X5fXikr92wd0MpkJLL7eI0Ga8ZYPTYrlovPTFfNyPKz0EvPw
	 VCHR9PpW+VVl1NaPJZFx41rhIrcoCxH0KSu/aQPcTl8PZSP4WVjOQ4Km8Gbm6249R2w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797728976;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:Date:Subject:Message-ID:In-Reply-To:References:To:Cc:
	 Content-Type:Content-Transfer-Encoding:MIME-Version;
	bh=wD4HKV8Ex9QO9aG3qpTgm9DInygUWR6LuOTUzunE4Eo=;
	b=SDBeRd/UvoJzoSqHheGggSjo7AxOHhGBIZDAfGt2zOiasbaOwMJxlyTrOgnt0RBJ5ssW
	 m/A0AUb1v1Zvt/iqug5QgdIIIeEXBfpZsMErPdws2yza7aVdsIsr6DFGFT3Y0l11l1tBk
	 ktU1/umTiL5H+kqcQEAfd1Yxh7MJKPgKqFlDc0yOCNI7rFD0VviKleJlcB2b5e8e3NfxT
	 SKoMxuBok3Nws3ZNbhYeZJNPejSgDa1aB9tPkgWWBTl7bZoA4UeRO2vjswafAW1+vwouw
	 zstzFKfU/4jqLXsFSuap9atQLmPiobdJ68Vnz33sO1P98MDWsA9v8xtjnw/mf27kTkQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=KaGUJSmr;
	arc=none smtp.remote-ip=74.125.82.170
Received: from mail-dy1-f170.google.com (mail-dy1-f170.google.com [74.125.82.170])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 359F7606A332
	for <bpf@vger.kernel.org>; Sun, 20 Dec 2026 01:09:36 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 359F7606A332
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=KaGUJSmr
Received: by mail-dy1-f170.google.com with SMTP id 5a478bee46e88-38a43c0b706so5172504eec.0
        for <bpf@vger.kernel.org>; Sat, 19 Dec 2026 17:09:36 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797728975; x=1798333775; darn=vger.kernel.org;
        h=mime-version:content-transfer-encoding:content-type:cc:to
         :references:in-reply-to:message-id:subject:date:from:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=wD4HKV8Ex9QO9aG3qpTgm9DInygUWR6LuOTUzunE4Eo=;
        b=KaGUJSmrB0XT/nwQ7kjZH7gaD1CArAftqYZlZBEdVDVCL+DWMdixueC43pJSCDumb2
         l67xZd9bksBcD+CsbRPC4YdkcNJD7sJ869D1I8idZu+XKxnvTvt9X1ZOkakcsJTNG7cm
         rHF7KEZ0EgqljBFStlIexOxVxcVUt2AZVLGeHlv3AOR+iYu5K5ZEydNtVsxqWlHDtlGv
         X1NKFN8WTqXyFZJ04HTmfEsOq8v6bCt6ONYlABz9+x1KQZZbijzf6fJHCtPH3iB6Uc8j
         wtgYu2U+HhK08aeX20/qJ+QsHXWgrgmBwOq0IuoNuw2c05WDg3C2ugbqyHpUOjEyJbyC
         yUNA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797728975; x=1798333775;
        h=mime-version:content-transfer-encoding:content-type:cc:to
         :references:in-reply-to:message-id:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=wD4HKV8Ex9QO9aG3qpTgm9DInygUWR6LuOTUzunE4Eo=;
        b=vRal6yN7JyJAYm31mV6E28K7FjPLvGgv/h37ulspzkC3P+P+JSOwNw00He5CsI3B+f
         fw1KKtSnDU3k/dNE8RHEuqGKsyoJzE9N0CG4gkZuR/rsRBYHpdWkRWFDzU899/cdxmCY
         VlRMFfnGToBKfRaS9gyDsWJmiIla5to/X1vOvKtUlxRvK1Hs8js0Rz90NUDHXABCcKzK
         MfR21ORfa6FV1/GFD4WRbSYlMiXJATzejnKCbFZSohnf56auKl3xEG2dIrkQN6Zj/4Oa
         F6sHFbyWU9IOHhlUaiH2v0TapNXaWKNVGQdh/7tsV7HcT+lZAmm1B74JL1eIcVgBHv6I
         LIzQ==
X-Forwarded-Encrypted: i=1; AL+hErHGi4Z/vOsZdGcXrlkdKB+hnKHu3xJKd10IeowktQKYNrZsn8XZ7QTypS4L+4Y+TlJpdnU=@vger.kernel.org
X-Gm-Message-State: AB4q+uGCda5+US1giuXnM5QSB89D/5WQllFO+Kf3SOAUgAWzVu5glhdA
	8SoT0LqLJNfTobs4egH1okInA6iCrsb03PnhPSN/xiO7Juv7CjVU70Dt
X-Gm-Gg: AZFdTZe2T72JBHD1WrggdGxl9ciPl1fTKnvsnv2zPHZGdNAO2YxkC0FYkTIjPBNgPV0
	ZDBzd/vqt71hruw59Y0cBeVCZwB9wOFk7hzXkS/ufYRhoT05ee+dL95k+57IEMufeHkA0/iuFMV
	L9o66QNXU/LN1WRnfiv13AcOGV2DaSYgwcfFK4ieTNUqdpxkqUxYm76z5B6YqFBFQANZGgiktH+
	yvo/BkYSrGfyoTy66n/8mNJMnggkJXgBRtCOlNnMo1KryxZFLQqrNFgFcbwdErDz2mWHh8ZFLkK
	1qpP9F/fYW242CcNpgNF2+00iZWMMrrAQPCXAsNufL/YqNB+vyLVkdfGwY5YSaP3A/6wan2s1p4
	PfutHrcTxxT+FcwoxVbXzcbjkPGfh4RAKq1N1UwV6ETEwtUjkTotMv7ibl3D713yECcbnucC8MX
	B88/B0kzRGE163W4WzHKtNn6x/r1ACdiSXvAa/w8U3PtyrlQiUZ/2plmn0Fac2ct/T42OrsMefQ
	gDc17aj4ro+qOJeWIBIytrPDoctJ+CrQMD1BCh8HrSV6FSifjEqPnj1YWazdLYxqYXqRaIEb+7R
	qn2riIr8dUwgbMKA/Yeso0NxtrLa4MQ01Xi4+WvSf5J+GkGSOeT+6IO68KKSCCpPWTBfgEoruzh
	oqQz86Dk7gC0=
X-Received: by 2002:a05:7300:72c3:b0:38a:3d57:ac0 with SMTP id 5a478bee46e88-38a99c8bdbfmr4306051eec.0.1797728975188;
        Sat, 19 Dec 2026 17:09:35 -0800 (PST)
Received: from [172.21.0.2] (vldb.skku.ac.kr. [115.145.173.180])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-38a9a3652besm10518046eec.19.2026.12.19.17.09.29
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 19 Dec 2026 17:09:34 -0800 (PST)
From: Kyuwon Cho <kyuwoncho18@gmail.com>
Date: Sun, 20 Dec 2026 09:54:36 +0900
Subject: Re: [PATCH net v3 3/5] ip_tunnel: clear encapsulation metadata on
 decapsulation
Message-ID: <179772807673.90178.3343518896594131806@gmail.com>
In-Reply-To: <179752402947.3147.14305599023090182482@kernel.org>
References: =?utf-8?q?=3Cb48e3008f9aec8ecd6d645e1bba6ef3c106abb89=2E17972608?=
 =?utf-8?q?36=2Egit=2Ekyuwoncho18=40gmail=2Ecom=3E?=
 <179752402947.3147.14305599023090182482@kernel.org>
To: netdev-bot+sashiko@kernel.org
Cc: davem@davemloft.net, edumazet@kernel.org, kuba@kernel.org,
 pabeni@redhat.com, dsahern@kernel.org, idosch@nvidia.com, willemb@google.com,
 horms@kernel.org, i.maximets@ovn.org, jbenc@redhat.com, ecree@solarflare.com,
 ecree.xilinx@gmail.com, jesse@kernel.org, julius@bairaktaris.de,
 andrew+netdev@lunn.ch, ast@kernel.org, daniel@iogearbox.net,
 andrii@kernel.org, eddyz87@gmail.com, memxor@gmail.com, martin.lau@linux.dev,
 song@kernel.org, yonghong.song@linux.dev, jolsa@kernel.org,
 emil@etsalapatis.com, ihor.solodrai@linux.dev, john.fastabend@gmail.com,
 sdf@fomichev.me, david.lebrun@uclouvain.be, alex.aring@gmail.com,
 nhudson@akamai.com, mtottenh@akamai.com, aglasgal@akamai.com,
 m.xhonneux@gmail.com, netdev@vger.kernel.org, bpf@vger.kernel.org
Content-Type: text/plain; charset="us-ascii"
Content-Transfer-Encoding: 7bit
X-Mailing-List: bpf@vger.kernel.org
List-Id: <bpf.vger.kernel.org>
List-Post: <mailto:bpf@vger.kernel.org>
List-Help: <mailto:bpf+help@vger.kernel.org>
List-Subscribe: <mailto:bpf+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:bpf+unsubscribe@vger.kernel.org>
List-Owner: <mailto:bpf+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0

On Thu, 17 Dec 2026 16:13:49 +0000, netdev-bot+sashiko@kernel.org wrote:
> [Severity: High]
> Is the nested IPIP case from the commit message fully closed by this
> change?
[...]
> The xfrm tunnel-mode
> decap still seems to be left out.

Correct. With an IPcomp tunnel-mode state on the receiver, the nested
IPIP packet goes through xfrm_input() instead of ipip_rcv(), and with
patches 1-5 applied it still reaches prepare_frag() with the stale
record. v4 adds a patch that calls skb_clear_encap() in the decaps
block of xfrm_input(), which covers tunnel, BEET and IP-TFS mode.

> [Severity: High]
> This isn't a bug introduced by this patch, but the sink the commit message
> names is still unhardened at the end of the series.

This is left alone on purpose. The same check in ovs_fragment() was
proposed before, and the reviewers asked for the code that leaves the
stale record behind to be fixed instead:
https://lore.kernel.org/netdev/8842a086-aa7f-4d2a-936b-59dc35724d5c@ovn.org/
A negative-offset check would also miss stale positive offsets. This
series, together with add700666e13 and 210f0db78707 in net, clears the
record at every decapsulation path found so far.

pw-bot: cr
