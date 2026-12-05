Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.216.43
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796454777;
	b=g71SzqxLVPLNAy519PWhWbtFvDfAMBvg5i6rIjPJTmfRlw/Tdno4GaHlbAv3SpwfKKgh
	 I92Fgm71eajoJosjCnAG/LHE1cKKmvK8Q7KXOCFzqdfHDzozfQ3TAMA54aOdIEThQgdGQ
	 d8j4Vd4gR7PxiemlaH5DlZbhAsiEPvW4uUyPSNdKK3E/+u6h3gaNK4VugVa/POy1j4n7s
	 AMBRrzmlirEz02isimEjPd6izfeLx8S5OoNs1KtuCWiBY8Q0fBH9g1bytphaz8+vscrhr
	 LGRkecPuN1X1GMlrX2mmGO7XQF9SPTMmVGxXQns/zsdapgfsa2J24SJ+MTXXzfX2DQw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796454777;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Mime-Version:Content-Transfer-Encoding:Content-Type:Date:Message-Id:
	 Cc:Subject:From:To:X-Mailer:References:In-Reply-To;
	bh=/4jnqhwguOWabynm4H3vXI/XWCiJAOgwxfw9Fz2EpUg=;
	b=XzuMpsx4r0/69OLaLJvrp0dyDFM9GzF9aOJZPxx6mP3kdX1QWzjDKis9fgy+QwCqP0RY
	 C7fOlfREKjbh1JRAPeY58xbm3a/3w3pfugPUcLqypxQY5XL0D8k6GZMLQQSrBuVzqZPj5
	 v+iVvPqgEgbiFM8vpBUe7W7n7WNFPYgP5Xa8xgUsFimsR49MUyBkz/E63x6dTytUs8P+G
	 WIoKYehUjRP7xUtyJ7xzriP7N8OhwDFcK/Gquh4Dw5V4/kFIUVgyc1EqU0OAqfDI7l03E
	 6OT1mTY0YaaOEhBEtsnH6c7cRacL/S5o0j0Chw/dpygLBEvYPvy0uRK9xLeYEr6MlIQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Q1pAeMIx;
	arc=none smtp.remote-ip=209.85.216.43
Received: from mail-pj1-f43.google.com (mail-pj1-f43.google.com [209.85.216.43])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CEFDC606A322
	for <bpf@vger.kernel.org>; Sat,  5 Dec 2026 07:12:56 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org CEFDC606A322
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Q1pAeMIx
Received: by mail-pj1-f43.google.com with SMTP id 98e67ed59e1d1-3b501791bb5so905463a91.1
        for <bpf@vger.kernel.org>; Fri, 04 Dec 2026 23:12:56 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796454776; x=1797059576; darn=vger.kernel.org;
        h=in-reply-to:references:to:from:subject:cc:message-id:date
         :content-type:content-transfer-encoding:mime-version:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=/4jnqhwguOWabynm4H3vXI/XWCiJAOgwxfw9Fz2EpUg=;
        b=Q1pAeMIxNkgznBwn2ECj7Rya5UL5SKekhpvnv4AxOyYfLihIr/HQg3AhCf7t3TXyRG
         it9rb5fD+hFBxrDED+DZwAKsLojOLCoYKLZ7kr2WjPDnFaUBzIxcLHYMNJVhw2/Ukx5j
         1+bdPB/3yrS4NWZm9EgIFQmBnCvpZA0Do+XNYmHT0h4aMDFBNS+RIoHcbd4kmZ14PSaX
         2C4WoZfHh1n/wcTRKCInKrNrkK8q2BCX/urMz1298o9MIl3hhdlLrQwbYjDHUzhL1vug
         5ZIouqi2+d6blYpVJKWqarvelEQyM7Sghs4H3MjDnXfNlVzhMndCHjjjIYKY+651++Zk
         zI4A==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796454776; x=1797059576;
        h=in-reply-to:references:to:from:subject:cc:message-id:date
         :content-type:content-transfer-encoding:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=/4jnqhwguOWabynm4H3vXI/XWCiJAOgwxfw9Fz2EpUg=;
        b=NTz3in8Sccum7awVws34geB6xoWoHgk5Ft/Ck6/c6EUtL34FBa77pLcAtR7q8MpH8A
         jFQZsl0JgMUzgfD70hf/tvMqrAd5uixzy5BNyg8/etT/G57nO839TUAMt2dSwI14T0bN
         AVSqgOJQwwkBCZwxJ6CJefNFpC//OT1qxKg5dVUF6uu5VEsPDnKTMok51I4m0tz8FuCY
         EGFCEmxNUS0Pz90DwpYn2AZioV0WdgyRvE1OoW49T8EtHRttECmJwMnBM9EqcPRuF06o
         ZMbOembk0WKQEmPFOAwocb8Z9wHWiImfchTJRJ5Gcg/QgaAXbLk2QKR+cQm5Gls7N7P4
         x4Qg==
X-Forwarded-Encrypted: i=1; AL+hErFDhN1KJu6AojC19/2qkRNJLqCZkouWiXxpY9C9Sq5uwnOncyAWgyfZabe2KyXwrnbckC4=@vger.kernel.org
X-Gm-Message-State: AB4q+uG9DCLNWg/B3ysTUB8zkaRQ678IQ6iUR2rMcUxgeIulLBO+eAAD
	aYdpJ0WarS0hoVVPazDfYJHITI6VyoNJpPlxk6OXJNfgu0dQafb/7i1V
X-Gm-Gg: AZFdTZd3UpgqV3s86X9FNvyqAeOBW/cRaS65SRHmOAqVjPUFpVcH9WfNCsZJXsUwFLp
	Q10fTP2xqB4U0kBSybf4H66l5v7uDYlrnu9WguR4jAKjvgf+Zvom95/3si4FwokiEdKk/uM+zwn
	1RPFuk5kE1OtCMVQBPGSTnfQswLq4PV/2QGEPje0DQfDwDgxnuHh19IVcpJ0UZzzhoDkDQEQEUl
	92S4y0JD00DGsV/fkZ/vPMgUmjlPB5JhKV65WCQtvTTHhfvpj77Dvs4udwvZzYbWy0BxXSuDsNv
	ujgMxFZqhn4eY5U8fCbaHEoROYF5lzOO0SMnSRmnrjM+wWVXj+WMgLy0SPwijkul6vk/SGqEJf6
	6ilf37eKizh28BeZteYCsvHBjOA69eUl4vv04QM1IIoILX73VgU20xRmxOK3OlrcCCy8lNYSr4i
	aqpUJKf3Jqd3E25Tz+pLYMws0FICA6HYwZI+v63ypalFChmBiYf7FRfC+CQpddgXHXIlnnk0zeS
	6wW2AmDoX5BWMcAAWmmDaWWn7mZWLwrloXc4XopErhSq4BYTd46Yx4o9roepGn92BbRwfdVpPXK
	+bDdz7OPN1kxOxrJfn7VGy1z+pGbRktPhM3/mmdxC9uctZ/PDdrAwkHPpmRHC4LNN/0trmSy3b7
	CrjZgo5Qi7OVouGuf2B7IfLWK2VoHGUf5YCMlBJvpUFz6ZcsTxSwvVj4=
X-Received: by 2002:a17:90b:2ec8:b0:3a4:9dd7:296f with SMTP id 98e67ed59e1d1-3b5e063977fmr3460884a91.40.1796454775757;
        Fri, 04 Dec 2026 23:12:55 -0800 (PST)
Received: from localhost ([153.61.198.249])
        by smtp.gmail.com with ESMTPSA id 41be03b00d2f7-ce123592ab3sm2592377a12.13.2026.12.04.23.12.55
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Fri, 04 Dec 2026 23:12:55 -0800 (PST)
X-Mailing-List: bpf@vger.kernel.org
List-Id: <bpf.vger.kernel.org>
List-Post: <mailto:bpf@vger.kernel.org>
List-Help: <mailto:bpf+help@vger.kernel.org>
List-Subscribe: <mailto:bpf+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:bpf+unsubscribe@vger.kernel.org>
List-Owner: <mailto:bpf+owner@vger.kernel.org>
Precedence: list
Mime-Version: 1.0
Content-Transfer-Encoding: quoted-printable
Content-Type: text/plain; charset=UTF-8
Date: Sat, 05 Dec 2026 07:12:54 +0000
Message-Id: <DNCM2IH1AF52.U1AE65JOQ26V@gmail.com>
Cc: "dzm91@hust.edu.cn" <dzm91@hust.edu.cn>, "dddddd@hust.edu.cn"
 <dddddd@hust.edu.cn>, "hust-os-kernel-patches@googlegroups.com"
 <hust-os-kernel-patches@googlegroups.com>
Subject: Re: BUG: general protection fault in step_into() via
 BPF_MODIFY_RETURN on security_path_mknod()
From: "Alexei Starovoitov" <alexei.starovoitov@gmail.com>
To: =?utf-8?q?=E6=A2=85=E5=BC=80=E5=BD=A6?= <kaiyanm@hust.edu.cn>,
 =?utf-8?q?bpf=E9=82=AE=E4=BB=B6=E5=88=97=E8=A1=A8?= <bpf@vger.kernel.org>
X-Mailer: aerc 0.20.1-357-ga8fcb8d99360
References: <7cd9557c.7ce2.1a244cf3cbd.Coremail.kaiyanm@hust.edu.cn>
In-Reply-To: <7cd9557c.7ce2.1a244cf3cbd.Coremail.kaiyanm@hust.edu.cn>

On Sat Dec 5, 2026 at 6:06 AM UTC, =E6=A2=85=E5=BC=80=E5=BD=A6 wrote:
> Our fuzzer tool discovered a general protection fault vulnerability that
> is triggered through the BPF subsystem. A

Pls submit a patch with a fix and do not send such patch-less reports anymo=
re.
They will be ignored.
