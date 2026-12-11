Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.216.98
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796948670;
	b=3Ejvx5ymWz1ExrROOIFFroOh00lkdJCKs3f53IH51kmBe+xFk3XvZgOYMUHMhintEZvU
	 4fJO0ICa5Cv1/j1BIW6em6LSNa67X66sSUIB+8CRF7OjYU5R5HTeOAskJWo9sPb/YFKJw
	 lLgHLd/0EBYHFpd1OcnVrVmydrs7Tl84euyxcKIuysT5WVlwhjspedS7W3XS2487AaoaN
	 Cd4drkMpqnK6c01YVJTgEm7z1WOz1WzbVd5lJ0C9URMpwh6Hn5iGrLMVdq7QrjcGmIpA+
	 WkzDLY1iRAV19aP4YObzxy/Gt0z4PfJxn5XxB4lhyUAq6plkkRpzEFfv3b5rlQooMTg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796948670;
	h=DMARC-Filter:Received:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:X-Relaying-Domain:
	 X-CFilter-Loop:Received:DKIM-Signature:X-Forwarded-Encrypted:
	 X-Received:X-Received:MIME-Version:References:In-Reply-To:From:Date:
	 X-Gm-Features:Message-ID:Subject:To:Cc:X-DetectorID-Processed:
	 Content-Type;
	bh=7yEcz+r0A8cqqFY6IaYKKpzjocb8C+ofod8XLmasXtc=;
	b=baH7Y2s6rjbhL2I0+6UdUV9VCLGeD82DYc4oRWkl72WjYDSU6quOJDowAbIR/iG2ffGQ
	 Fc5LZmWjXhjj5QFzEU11a8PvlXiAtBLvFTx9SaB/y4sN9rSCcJ2Qdx8e8QxUL65CHuFnA
	 RS3pcMxBLBkoly2G+EfB62VzaMjp/kChWpqHG4eYQxzhFM3J9xcIZ3xyNASfFNuDQ3h4J
	 e/IqSKtBU/I6dRkF5kxguBJdHDdoc+c4vWcKMpEi3i1w4A6aa4Gt14q9disj8PkNip83i
	 oWcHr8Tof3EqcJzqRtHqUPrJUAF10Lu+iuq0dFTideXT0sFKgsJ5bFPJlIgRxDcZA/w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=broadcom.com;
	spf=fail smtp.mailfrom=broadcom.com;
	dkim=pass header.d=broadcom.com header.i=@broadcom.com header.a=rsa-sha256 header.s=google header.b=XmUGAljE;
	arc=none smtp.remote-ip=209.85.216.98
Received: from mail-pj1-f98.google.com (mail-pj1-f98.google.com [209.85.216.98])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C3B3D606A31D
	for <bpf@vger.kernel.org>; Fri, 11 Dec 2026 00:24:29 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org C3B3D606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=broadcom.com
Authentication-Results: smtp.subspace.kernel.org; spf=fail smtp.mailfrom=broadcom.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=broadcom.com header.i=@broadcom.com header.a=rsa-sha256 header.s=google header.b=XmUGAljE
Received: by mail-pj1-f98.google.com with SMTP id 98e67ed59e1d1-3b532dfb874so202533a91.3
        for <bpf@vger.kernel.org>; Thu, 10 Dec 2026 16:24:29 -0800 (PST)
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796948669; x=1797553469;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:dkim-signature:x-gm-gg:x-gm-message-state
         :from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=7yEcz+r0A8cqqFY6IaYKKpzjocb8C+ofod8XLmasXtc=;
        b=nvaZh9hlICSlYCO42Ol602qZkCLAGTJ6bpV/9KfBvpGnb0Isi/KFdL3qyQe6gPbybI
         +UzzNBuyStUxSBfRTQ1ru2d21gSP30diG2aLZ/Q8h9x/b1e8KcFnYvAXfCImIEWVg+zf
         4jXfz4Vjy0BXgcIxAsixKfrmbrWYOWNjp+GbxNiCtN44kfi23wrtkfRZu8NDcx3RnhdV
         n0NT5nhrG+TjpF5i+gotN/f4xef6yamegBKluD25j5Xdc/GVB85UKdiJfdQ2sQpWXhc0
         XuuIOhj5osvWNDt9AwVoZS0WZANHoQD7NS3CghQ/XAGSoh2ohLHm20dz5kc1PrlRQbS5
         G67w==
X-Forwarded-Encrypted: i=1; AL+hErHLGpuO5xbuAYpqz1cnXAepAaqXiShSt5vewlH8M4w93AuFWEbp3+nVfJh4pMPWSvVPv6g=@vger.kernel.org
X-Gm-Message-State: AB4q+uEeuyNovDAHsB3kg/Rt729Fe4d0uZCQWAflRKZGXAf/7RKjS+iG
	+0xiErx9RyaskBy9oxsevZgiD8gr0xy6v+E0VWjOl1l4PI3YmP+FLzhXGeYhRnSSqaqFE1ER0Fh
	b7tgGo4K315uoU9s5MB6AKnHSbcrCNGBIqFS147vFXgZCjo1f+A8uIW16KT/Yg0adEK79DUl8AV
	xfdkY24VfKwxfAKvdejDhdnEStRiw+QuLaBZpSdCramimFjGDsmyV3AyLFk3wMEjv4FN1npNd/H
	RyUhRo=
X-Gm-Gg: AZFdTZcP2lzBunWxzcxVf9LpanskPJJz9C2h7rO+8ehtev7IryxBXfD8DqQNuDMgLQz
	hE8idJe66aN5fE0cMmjyMmaJfhtJ4Fx5/cj61QF6X7RUO5EjAFF0f89lZxBcqKKMBpRIgdBVRGe
	CgJQ7nPrp49ljMHPSmw43f2RCJeaexLq8Fb/vbzSeGMZzAuOyAt+k6jU50rnDzs7Tgyjowc8d7C
	z+KHlxZbouGJjrv7pLtu/dlTBKwJXB/b9uY4yFKVC1Uujg1YjA1TPhRCLkkYSXcav44LHG+82rZ
	BXHJazGYNVsCBQVkkC4korYpkKU5hVk0HzuF+d4CrP8OvGdnbhAPPjJmngC+K9joab4ZG+FCEVv
	FOVjjxox58fxAOpvzm+YQsWo3w+0p48X6Vwml76/419mpEov9Q7hSFfLrbvlt3tEMP3dhKycOWC
	1PvK3RqbvJ9GQzCSbN3kH2BBr9KK7y6lgwWOhD8g==
X-Received: by 2002:a17:90b:3c41:b0:3b5:cf2c:be6 with SMTP id 98e67ed59e1d1-3b8ba82bfc0mr540185a91.64.1796948669069;
        Thu, 10 Dec 2026 16:24:29 -0800 (PST)
Received: from smtp-us-east1-p01-i01-si01.dlp.protect.broadcom.com (address-144-49-247-125.dlp.protect.broadcom.com. [144.49.247.125])
        by smtp-relay.gmail.com with ESMTPS id 98e67ed59e1d1-3b8bf0498bbsm175178a91.5.2026.12.10.16.24.28
        for <bpf@vger.kernel.org>
        (version=TLS1_2 cipher=ECDHE-ECDSA-AES128-GCM-SHA256 bits=128/128);
        Thu, 10 Dec 2026 16:24:29 -0800 (PST)
X-Relaying-Domain: broadcom.com
X-CFilter-Loop: Reflected
Received: by mail-ej1-f69.google.com with SMTP id a640c23a62f3a-c50c9af44d6so17346366b.1
        for <bpf@vger.kernel.org>; Thu, 10 Dec 2026 16:24:27 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=broadcom.com; s=google; t=1796948667; x=1797553467; darn=vger.kernel.org;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=7yEcz+r0A8cqqFY6IaYKKpzjocb8C+ofod8XLmasXtc=;
        b=XmUGAljEKhdWbaLVDVbfy9thB/36LuF39lXuYh9M/953tjkCbgmr4+O9GNm403M+Tj
         v3Ey+PcRBgKhlgQDDjcZKU5R1wW+WyebxRCugn1GJeUqsPom4WP5qev7ogxezZNCUX15
         5w1R6YXkeYSxzVD6BAUe+j/wnlM4nh96ZPNlw=
X-Forwarded-Encrypted: i=1; AL+hErGbEWYcqFirwGTFVzS/vCL6LEYMXKwkUa02pVWJ8DLRHyU62Up1qqJgrOdjlZ5NhMt+nkQ=@vger.kernel.org
X-Received: by 2002:a17:906:4fc4:b0:c55:a2bc:f847 with SMTP id a640c23a62f3a-c55d6f1110fmr3781466b.0.1796948666990;
        Thu, 10 Dec 2026 16:24:26 -0800 (PST)
X-Received: by 2002:a17:906:4fc4:b0:c55:a2bc:f847 with SMTP id
 a640c23a62f3a-c55d6f1110fmr3779266b.0.1796948666604; Thu, 10 Dec 2026
 16:24:26 -0800 (PST)
X-Mailing-List: bpf@vger.kernel.org
List-Id: <bpf.vger.kernel.org>
List-Post: <mailto:bpf@vger.kernel.org>
List-Help: <mailto:bpf+help@vger.kernel.org>
List-Subscribe: <mailto:bpf+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:bpf+unsubscribe@vger.kernel.org>
List-Owner: <mailto:bpf+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261210165050.3047125-1-bjorn@kernel.org>
In-Reply-To: <20261210165050.3047125-1-bjorn@kernel.org>
From: Michael Chan <michael.chan@broadcom.com>
Date: Thu, 10 Dec 2026 16:24:13 -0800
X-Gm-Features: Aa3M54rq900A85h73_w5GiydI3TYYqemxY728kqTq-wEJ9O3pLfE-gCwUIstMKU
Message-ID: <CACKFLinvtg0NjUgg45oar3uTnwCnypH=LCvf2uyUf_sGRDxGZQ@mail.gmail.com>
Subject: Re: [PATCH net v2 0/3] bnxt_en: Fixes for queue restarts
To: =?UTF-8?B?QmrDtnJuIFTDtnBlbA==?= <bjorn@kernel.org>
Cc: Pavan Chebbi <pavan.chebbi@broadcom.com>, Andrew Lunn <andrew+netdev@lunn.ch>, 
	"David S. Miller" <davem@davemloft.net>, Eric Dumazet <edumazet@kernel.org>, 
	Jakub Kicinski <kuba@kernel.org>, Paolo Abeni <pabeni@redhat.com>, Alexei Starovoitov <ast@kernel.org>, 
	Daniel Borkmann <daniel@iogearbox.net>, Jesper Dangaard Brouer <hawk@kernel.org>, 
	John Fastabend <john.fastabend@gmail.com>, netdev@vger.kernel.org, bpf@vger.kernel.org, 
	Stanislav Fomichev <sdf@fomichev.me>, Ajit Khaparde <ajit.khaparde@broadcom.com>, 
	Somnath Kotur <somnath.kotur@broadcom.com>, 
	Michal Swiatkowski <michal.swiatkowski@linux.intel.com>, Simon Horman <horms@kernel.org>, 
	David Wei <dw@davidwei.uk>
X-DetectorID-Processed: b00c1d49-9d2e-4205-b15f-d015386d3d5e
Content-Type: multipart/signed; protocol="application/pkcs7-signature"; micalg=sha-256;
	boundary="000000000000fcaa18066250b668"

--000000000000fcaa18066250b668
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

On Thu, Dec 10, 2026 at 8:51=E2=80=AFAM Bj=C3=B6rn T=C3=B6pel <bjorn@kernel=
.org> wrote:
>
> Fixes for bnxt queue restarts, which upstream does when TPH moves the
> steering tag of a queue's IRQ, see bnxt_tph_update(). Patch 1 stops a
> restart with XDP from resetting BQL of TX queue 0, which crashes in
> dql_completed(). Patch 2 stops it from allocating aggregation rings the
> device does not use, which makes firmware refuse the next ring
> reservation. Patch 3 returns the fragments of XDP_TX frames that are
> in flight when a restart frees the TX ring.
>
> The test machines have TPH enabled but no ACPI steering tags, so IRQ
> moves restart no queue. All three were reproduced on BCM57504 NICs
> with a test-only debugfs hook that restarts an RX queue the same way,
> and are fixed by this series, also with KASAN, kmemleak and lockdep.
>
> I found these while adding AF_XDP memory providers to bnxt, which
> restart queues on socket bind.

For the series:
Reviewed-by: Michael Chan <michael.chan@broadcom.com>

--000000000000fcaa18066250b668
Content-Type: application/pkcs7-signature; name="smime.p7s"
Content-Transfer-Encoding: base64
Content-Disposition: attachment; filename="smime.p7s"
Content-Description: S/MIME Cryptographic Signature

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
DPVtLUtep/P3evQuAtTQRaKedjamBcUpJ7qUhBuv/Z07LlLIlB/vfNSPWe1V+njTezc8m3VfvNEC
qEpXasPSfDgfcuUhcPR+7++oUDaTt9iqGFOjwiURxx08pL6ogSuiT41O4Xu7msabnUE6RY0O0xR5
5UGwbpC1QSmnBq7TAy8oQg/nNw4vowEh3S2lmjdHCOdR270Ygd7jet8WQKa5ia4ZK4QdkS8+5uLt
rMMRyM3QurndiZZJBipjPvEWJR/+jod8867f3n0CAwEAAaOCAd0wggHZMA4GA1UdDwEB/wQEAwIF
oDAMBgNVHRMBAf8EAjAAMIGTBggrBgEFBQcBAQSBhjCBgzBGBggrBgEFBQcwAoY6aHR0cDovL3Nl
Y3VyZS5nbG9iYWxzaWduLmNvbS9jYWNlcnQvZ3NnY2NyNnNtaW1lY2EyMDIzLmNydDA5BggrBgEF
BQcwAYYtaHR0cDovL29jc3AuZ2xvYmFsc2lnbi5jb20vZ3NnY2NyNnNtaW1lY2EyMDIzMGUGA1Ud
IAReMFwwCQYHZ4EMAQUDAzALBgkrBgEEAaAyASgwQgYKKwYBBAGgMgoDAjA0MDIGCCsGAQUFBwIB
FiZodHRwczovL3d3dy5nbG9iYWxzaWduLmNvbS9yZXBvc2l0b3J5LzBBBgNVHR8EOjA4MDagNKAy
hjBodHRwOi8vY3JsLmdsb2JhbHNpZ24uY29tL2dzZ2NjcjZzbWltZWNhMjAyMy5jcmwwJAYDVR0R
BB0wG4EZbWljaGFlbC5jaGFuQGJyb2FkY29tLmNvbTATBgNVHSUEDDAKBggrBgEFBQcDBDAfBgNV
HSMEGDAWgBQAKTaeXHq6D68tUC3boCOFGLCgkjAdBgNVHQ4EFgQUJbO/Fi7RhZHYmATVQf6NlAH2
qUcwDQYJKoZIhvcNAQELBQADggIBABcLQEF8mPE9o6GHJd52vmHFsKsf8vRmdMEouFxrW+GhXXzg
2/AqqhXeeFZki82D6/5VAPkeVcgDeGZ43Bv89GHnjh/Vv0iCUGHgClZezpWdKCAXkn698xoh1+Wx
K/c/SHMqGWfBSVm1ygKAWkmzJLF/rd4vUE0pjvZVBpNSVkjXgc80dTZcs7OvoFnt14UgvjuYe+Ia
H/ux6819kbi0Tmmj5LwSZW8GXw3zcPmAyEYc0ZDCZk9QckL5yPzMlTAsy0Q+NMVpJ8onLj/mHgTk
Ev8zt1OUE8MlXZj2+wgVY+az2T8rGmqRU2iOzRlJnc86qVwuwjL9AA9v4R13Yt8zYyA7jL0NiBNP
WaOSajKBB5Z/4ZVtcvOMILD1+G+CVZX7GUWERT9NRXw/SyIEMU59lFbuvy4zxe3+RbOleCgp3pze
q8HE2p9rkOJT3MkCNLxe+ij4RytIvPQXACsZeLdfTDUnjeXCDDJ9KugVhuqMelAZc4NissPz8FOn
2NK++r5/QamlFqYRhsFxSBIvhkh2Q/hD3/zy4j17Yf/FUje5uyg03FblSBOk2WYpRpXEuCpyn5pb
bYVIzfhQJgwGfO+L8BAeZIFjO1QL3s/zzn+RBlTl4wdDzh8L9eS+QEDhMcSsqb4fFRDbsoVuRjpx
R5MunSUzk4GcmmM19m7oHhPGeKwIMYICVzCCAlMCAQEwYjBSMQswCQYDVQQGEwJCRTEZMBcGA1UE
ChMQR2xvYmFsU2lnbiBudi1zYTEoMCYGA1UEAxMfR2xvYmFsU2lnbiBHQ0MgUjYgU01JTUUgQ0Eg
MjAyMwIMZh03KTi4m/vsqWZxMA0GCWCGSAFlAwQCAQUAoIHHMC8GCSqGSIb3DQEJBDEiBCAHXWW3
MbtVZIlM0ATAt6w0gV/H0Bl9V/p1wQJL9X7FZzAYBgkqhkiG9w0BCQMxCwYJKoZIhvcNAQcBMBwG
CSqGSIb3DQEJBTEPFw0yNjEyMTEwMDI0MjdaMFwGCSqGSIb3DQEJDzFPME0wCwYJYIZIAWUDBAEq
MAsGCWCGSAFlAwQBFjALBglghkgBZQMEAQIwCgYIKoZIhvcNAwcwCwYJKoZIhvcNAQEHMAsGCWCG
SAFlAwQCATANBgkqhkiG9w0BAQEFAASCAQBNH6vzUpQLyx2buUTT5WHS7dLTuSPSryh36o0GZYFe
Fd1eUbk/IQQYJoA2HIt89Dogj/Yf8NwWfttwt2HvEk5pQ+SvYrE4144c2ebKfTl2uFA4XvdrAwAq
7Gq53EevJ2kqQuzhr/JFicfN0xfRI6OPu81tr9ypuzHut6foNYX6vkUt8HFY+Q7wl8ADcfiYPOGA
kktwWVN7RZIoKeMHA+5qagemN+ce8Tz1ZFlDMpMge99IgWSgUfncQobpUp+PO1wYxqX3YrNJr6Ye
AtV+hKVv5ZNxLfI4nQVhi0CEhpk9meNmzXVBMsWT0lPUQH2cG8KNzK/0KPElTohnG8ivhRa3
--000000000000fcaa18066250b668--
