Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.176
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798596122;
	b=Nw02ztCtucmrAOQNwGPzgWUpnC0PME59VMskZRAgfe6Favc5eAC1yNHyqBwu9npEuxGU
	 rcqrbNX+2J00pb4pBc9zcGLMs8vdejS+ySkqCSEVeTMjeLvpGLZB+IRqNkl6I/5oBOO6W
	 A0+WXYYwIMGpJETWvWElFbP2TQ+zzQoHlEZg2bLqhEs4WH6et4vq0lNCLgBD4YWzs9uMU
	 HYMDiq3+j+mdCgpqLcuwF09bLmTbKt30/DDwZDSsRV/Tf6r71/WbDuxNRC8ffpde5YE3O
	 juDxgyCGp1QKsdVSmTA7JVGK8EJO2Nk8R0ltHCry6Cl4QhuRNwH5L/d2j1CXEMNkWkQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798596122;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:Content-Type:Date:
	 Message-Id:To:Cc:Subject:From:In-Reply-To:References:
	 Content-Transfer-Encoding:MIME-Version;
	bh=s3QpltO2mqgEpxh7VCssWwr6u9TZj/Hhg0v+XdOkEkc=;
	b=Iyfw0IoIzH9qK1I9f6xISTDKdRNk+WMPp3MBoeUnSK3tFrI9l54LHZYE1HlmmSbH39zi
	 XYdl6hF/QXemDcm8xQD3cSVp7Y+xP3ekOG1pEP0oiRTPGCo+1wY++iRkBsq0+ptFtjcJu
	 O+ule4ES4KdywNr7u3wuWGsQoXlIQOWp56KGxn/Ju5NSsryzpSgd6iRgPjRIs9OVorNcH
	 Gt6a0JQtK/qPN6P0hdh9E/l1/1yKtS0YTE7cdgsrfAp3rYTbAFkQY5waM6+A5einSnde+
	 bsW/uGLx2eVQoBrz0q6vaWGy60WYMhQGWFfPuQt6NQ39QVvi7lCc9vy0JubqA5WxM5Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=z5wTq7lH;
	arc=none smtp.remote-ip=209.85.221.176
Received: from mail-vk1-f176.google.com (mail-vk1-f176.google.com [209.85.221.176])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 47B40606A31F
	for <bpf@vger.kernel.org>; Wed, 30 Dec 2026 02:02:02 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 47B40606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=z5wTq7lH
Received: by mail-vk1-f176.google.com with SMTP id 71dfb90a1353d-5f03ccb1e11so2121875e0c.0
        for <bpf@vger.kernel.org>; Tue, 29 Dec 2026 18:02:02 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798596121; x=1799200921; darn=vger.kernel.org;
        h=mime-version:content-transfer-encoding:references:in-reply-to:from
         :subject:cc:to:message-id:date:content-type:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=s3QpltO2mqgEpxh7VCssWwr6u9TZj/Hhg0v+XdOkEkc=;
        b=z5wTq7lHxSkgECLlmOJrOCkm2rZdSsrAWuvcb/dv/KL+6qXe0nZ5Sp+fPSpuonWY9R
         vZYj43pN8YebnwUbHDb6po9/ih2VYI/7+XpTarM0uWuK3WzYpBuRD16ZGJ5wzVYJodKf
         2KjpfSNnrmxj8ePCOjN+WxuYvWOv0v+ctS4Hkc65KoKofUrr3EpDTDGL5ev0jzo/EzQO
         nYFZXTdO2xX7EWJEjG5X7egHFtqqzYxUp4y2ocZqxmgz1v5lr9TvBcK1u05onDh3sywj
         5IKw5C7b4Xu1lnW1VOE7ZSisGxkHEYJfP23ZfE/O9qHkhIo6wERxJMa2A/dz8y7JT3iv
         27OA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798596121; x=1799200921;
        h=mime-version:content-transfer-encoding:references:in-reply-to:from
         :subject:cc:to:message-id:date:content-type:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=s3QpltO2mqgEpxh7VCssWwr6u9TZj/Hhg0v+XdOkEkc=;
        b=tEzHaa0Hr4M2Erdj368/ex6pCP22mnfOmWtora6Kfx0GG9GaWk46ZccTN2SZqQjmJr
         uPBWIOUBZr80epPWZBJlo2ucNzlNL7AkIiTu/3irN9reXF9C9wclruyxL99qzEyT8vLN
         ViHxrLrkIOqxNHbSke3vDXMc9vl8Vy/2Y/7i/BD8G5y3TmmHKbqFF3NVCt6OQ51bI+ib
         fiXd7ZTT1a5nB5wabPF4jgQiLZ3qEPgT+Yb1DzpKcl364pAyCW06I3Ty7CZ6BggHplML
         weUYFGmxLylqO5v2XXVc/Uis+APx5KPkDVHQs/NW4vZMNaf3Gc0r+duN6Hc+DPxYaRAg
         gzMw==
X-Gm-Message-State: AB4q+uFIo3lJiC/CiLLZcjSeoaBMfARBHmX+evUpVg3FKVxKL0YhJavC
	rPdNrATRJNT4sUaAmtkDlfK5WGVaVKOc2L46n4dR8ouHUiqXycysWGxJ
X-Gm-Gg: AZFdTZc9dbmMTD9/pWjiHvN7tyUz+KTWoNy5Inxq5w+aU0zTn94iypBo4CWCCGC9Ycs
	PbwJPf5fCLKHo41gQ/bLpUKwn94PS7vO2oyFoPM4vrnCBoL2P1Bc08NZ2EwI3Qwz0Dyfbl6EmFi
	qkjtaI3O2rsPrCi1JWONpeygXrEbpLCIR7WFFWC0384CtsqGGa7QPblvjT+Q7CaNRf5T6/4KpxH
	7tZG1nks1kpf9N3ZLvXwAPbk9Ip0WC31X/O27se9SIZVJydXSmiaPrSIc0y1KNKeCHqARf7ilvK
	VjqBKH79qkl4ohxOkzMeMr7zKeuU80sOnw3IV+KoSq8BDxRLfFI2qu/fjcYIPINumxYQdsFHlad
	Sz54sb4ivrIC4M515Gu5zj4sKHQiC9Ikp32a7Rp4Al5KEWdoziBt9c1MdpQa/CwKSBx7zrX4qRH
	x2o6g3bRvb55f69dsqFomOcjn1M/llWP6SlWlCPYpaedegHCGwZ8z7saNT1L7K5skxFkRTTW7Vv
	hGR2zy1m/Lic0LrzUppY2hZ+UPSVaF12hod2Abv9W0VsLxxM2bMMYhK2BtQKER2YXSzhXWABgel
	rf6fnZazoGtK2oI45ipRB3M8H0CNnSSzNe2OkoEqkfMCpOfW0hjnVfPh7yTG9e2vDCpxvO5L7rI
	pUrRHSMFxb+LeFAUNLwX2GE1dJp6Ia0LKPSe2vjRvUJETK5ldGHGwjvrncnU9TGVLYdlCj7t9Aq
	g=
X-Received: by 2002:a05:6122:3291:b0:5f1:cb48:3f54 with SMTP id 71dfb90a1353d-5f1f4be1722mr7880234e0c.16.1798596120983;
        Tue, 29 Dec 2026 18:02:00 -0800 (PST)
Received: from [127.0.0.1] (14.43.72.136.bc.googleusercontent.com. [136.72.43.14])
        by smtp.gmail.com with ESMTPSA id 71dfb90a1353d-5f20a01da0bsm5006036e0c.10.2026.12.29.18.01.59
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 29 Dec 2026 18:02:00 -0800 (PST)
Content-Type: text/plain; charset=UTF-8
Date: Tue, 29 Dec 2026 18:01:57 -0800
Message-Id: <DNXP41IXUCAG.1ZNI2R9DC4PP8@gmail.com>
To: "Ruslan Semchenko" <uncleruc2075@gmail.com>, "Quentin Monnet"
 <qmo@kernel.org>
Cc: <bpf@vger.kernel.org>, "Daniel Borkmann" <daniel@iogearbox.net>, "Andrii
 Nakryiko" <andrii@kernel.org>, "Eduard Zingerman" <eddyz87@gmail.com>,
 "Kumar Kartikeya Dwivedi" <memxor@gmail.com>, "Martin KaFai Lau"
 <martin.lau@linux.dev>, "Song Liu" <song@kernel.org>, "Yonghong Song"
 <yonghong.song@linux.dev>, "Jiri Olsa" <jolsa@kernel.org>, "Emil
 Tsalapatis" <emil@etsalapatis.com>, "Ihor Solodrai"
 <ihor.solodrai@linux.dev>
Subject: Re: [PATCH bpf-next] bpftool: Bound sscanf() field widths in
 kernel_syms_load()
From: "Alexei Starovoitov" <alexei.starovoitov@gmail.com>
In-Reply-To: <20261229211230.72871-1-uncleruc2075@gmail.com>
References: <20261229211230.72871-1-uncleruc2075@gmail.com>
Content-Transfer-Encoding: 8bit
X-Mailing-List: bpf@vger.kernel.org
List-Id: <bpf.vger.kernel.org>
List-Post: <mailto:bpf@vger.kernel.org>
List-Help: <mailto:bpf+help@vger.kernel.org>
List-Subscribe: <mailto:bpf+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:bpf+unsubscribe@vger.kernel.org>
List-Owner: <mailto:bpf+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0

On Tue, Dec 29, 2026 at 01:12 PM Ruslan Semchenko <uncleruc2075@gmail.com> wrote:
> The "%s" and "%[" conversions that parse /proc/kallsyms have no field
> width. Add widths matching the sizes of kernel_sym::name and
> kernel_sym::module.

No need. Nothing can overflow here.
sscanf() copies from buff[256] into name[256].
module[64] gets at most MODULE_NAME_LEN = 64 - sizeof(long) bytes.

> While at it, replace the stray 's' after the module scanset with the
> closing ']' that was meant to be matched.

That changes nothing. The 's' is after the last conversion,
so sscanf() returns the same value.

pw-bot: cr
