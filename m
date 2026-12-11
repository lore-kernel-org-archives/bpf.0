Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.216.97
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796948528;
	b=lbVDEF75mdlJpRmBQyBQ/5a4gzf1GG7uC16FEpNqoRYMV3J5kBsKuGQm1pBXo0RkdzIV
	 eMkoZDitQKSZDXJ9ZQIR+dK6bMf2XQ8X+7mdFzoKYO1pVaRoVp1lVZL43pKXqIgQU2Czj
	 qSFPChoW8nafE86KC09vTOcgagjEUnlyjPR7U+VUYBAMkvQZEMBmHpCD24JecCikSJsLu
	 CL40CfNrc0yFPTNO0drlHWv2cq6IR8RI/PKeqCi6mnRpfqEviiSIVitpMLlJGPtGIHxaP
	 w8nl1bByneHQuJH+8Bv54LzOiXyAS/o8/4GvLYLqCB/qTAzwyMyerLknRAaFJrpDRwA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796948528;
	h=DMARC-Filter:Received:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:X-Relaying-Domain:
	 X-CFilter-Loop:Received:DKIM-Signature:X-Forwarded-Encrypted:
	 X-Received:X-Received:MIME-Version:References:In-Reply-To:From:Date:
	 X-Gm-Features:Message-ID:Subject:To:Cc:X-DetectorID-Processed:
	 Content-Type;
	bh=+h4dngHXCpNiMG5IaoMsREo3YadXuoL0e+73kFC5pag=;
	b=rV5BMFGM/1+CZd3HCvQr2UwrsAebZoieu0p08GraEmn2eR5FpssgVRTbXlQ0j+NT69Vo
	 yj+Rdvo87DCvQejQlGtFgCKAZb6bUJIULgZ5BYm9LZKmlntNBtYZzdhLzk0Ax73Vi28kk
	 rJlms/O3WmAiVVRXki2ZKnCizVbmouSKKYTupS8fuTjiQmX8cBTQQaJnqy5OvmmZIG0Dr
	 rj5il8AQsh3ZgMIAtK8ffMvfgoKivUjRsyBXAzlmjXxdu13ZeS7qSDX0JTStnlqefujOK
	 L+fLALvQt+ycvC+Na4t61L59om/oMP3J9pcOqTbqGw0/v2O9wcekl0yzip6csQNQpuQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=broadcom.com;
	spf=fail smtp.mailfrom=broadcom.com;
	dkim=pass header.d=broadcom.com header.i=@broadcom.com header.a=rsa-sha256 header.s=google header.b=RnIWFIip;
	arc=none smtp.remote-ip=209.85.216.97
Received: from mail-pj1-f97.google.com (mail-pj1-f97.google.com [209.85.216.97])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 70A65606A31D
	for <bpf@vger.kernel.org>; Fri, 11 Dec 2026 00:22:07 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 70A65606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=broadcom.com
Authentication-Results: smtp.subspace.kernel.org; spf=fail smtp.mailfrom=broadcom.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=broadcom.com header.i=@broadcom.com header.a=rsa-sha256 header.s=google header.b=RnIWFIip
Received: by mail-pj1-f97.google.com with SMTP id 98e67ed59e1d1-3b402824d07so220091a91.1
        for <bpf@vger.kernel.org>; Thu, 10 Dec 2026 16:22:07 -0800 (PST)
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796948527; x=1797553327;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:dkim-signature:x-gm-gg:x-gm-message-state
         :from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=+h4dngHXCpNiMG5IaoMsREo3YadXuoL0e+73kFC5pag=;
        b=rwCcnPprIXGrE633MQTIORzgU7BFdu++1BwkMHKiaJ+/Nvs/7lahn5DYRjPSP/5koq
         8f/bXCimip9DlpT8lNHKM1rFY8CFirqGlrqF+uIKgGZGW0Pzpi0xATelV4Kh2aIG8lWc
         sA47EM/HA/DS6mHxepoO8gaiGuL3iSvdOcH1NW6DkIH/M9h4RjbnD4FlIPhH8Xpaq1lr
         tDyWPZNLLy8G5ilr+ZzVkqBFSpdl85iX6n5RJQj7SOc706g0xxvjcrK9ONsR9kIjbX/h
         RwuoMNeXY5dBmegTov+YLeTvV3B/xWC70h5tW9GipILkSlucz6vyaFUK1wPunyxQwwVS
         2HnA==
X-Forwarded-Encrypted: i=1; AL+hErG8rN+n7AzMjQdBg0vX7wLFlnSwrmB0r9Mk0xLZ/JkHMyj0HarzamhECVaVI2MwT0bmUVI=@vger.kernel.org
X-Gm-Message-State: AB4q+uFNveyuNqZ/Nd0fn0Pjl1p21QweyzxB44wOwsaHbIu5xzViNDqr
	DUUBiA8nGUopJDc4gcvkBMYokPxo0xtc+f2+TGYmE9Tn/sT8fysU5cdUlzQ2BbSadgxSAE02b5+
	9M2LDTjJFKvZpLvLCXC2K5QMckARhYduirF++bkrCX1xW0aVTuW22Q0YNJfzTA9PMhczNedT3Dd
	Ty2dL8ZBTLzEgwi58G4MA6NRkBefLcUA1XiuKaywdhPPaC1s2BtLMobz80ifpn7RiWOPsfURMCF
	f6/Mcc=
X-Gm-Gg: AZFdTZf7/yp4rMmKE3L1TyD64wkW1R/hVlPzrwAYn6+/PPypSOLFM3BqG5JAPX+lGkJ
	QnkJdS9+RahKz4dcwSU63IWjWj4D4v7aXstvqqY3uTAPj65v8G+vauGZs0iw6wzbe4XttsViYAt
	Z/odaUuNxwlNKQXqIEORWin4QAk87v0xgvyGeTY7j4CYCNgiXMp+1nHLUDBTPtKK0H1dJ9R6G12
	JTlSFdLPswrHos7Kaan9LC1spmZx93A0T2ps/8O8us9524eE5wXzzdfLTPVG25L8c+FrzbuP6VS
	yFALr1i9sV0KJi5ohjODWpwKeKaakXUclOF0E8NhnUg7xiZG7qbVY1T3+5uHpCSW22VVoaHP54S
	3WwotFfgclJWhzIOn2SOhIlt04hccRCm8q4P7oDK3aHECtcg6zQYEptzhn6JGop98m4bS12zfZ2
	0VnrhhBhA3wD+KOtm8xcuEeAYw+xggj9DoIV8=
X-Received: by 2002:a17:90a:e7cc:b0:3b0:9a2e:b494 with SMTP id 98e67ed59e1d1-3b8ba8348e5mr630635a91.54.1796948525458;
        Thu, 10 Dec 2026 16:22:05 -0800 (PST)
Received: from smtp-us-east1-p01-i01-si01.dlp.protect.broadcom.com (address-144-49-247-20.dlp.protect.broadcom.com. [144.49.247.20])
        by smtp-relay.gmail.com with ESMTPS id 98e67ed59e1d1-3b8bf04e0dfsm148373a91.6.2026.12.10.16.22.04
        for <bpf@vger.kernel.org>
        (version=TLS1_2 cipher=ECDHE-ECDSA-AES128-GCM-SHA256 bits=128/128);
        Thu, 10 Dec 2026 16:22:05 -0800 (PST)
X-Relaying-Domain: broadcom.com
X-CFilter-Loop: Reflected
Received: by mail-ed1-f72.google.com with SMTP id 4fb4d7f45d1cf-6b85c9f9af9so291931a12.0
        for <bpf@vger.kernel.org>; Thu, 10 Dec 2026 16:22:04 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=broadcom.com; s=google; t=1796948523; x=1797553323; darn=vger.kernel.org;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=+h4dngHXCpNiMG5IaoMsREo3YadXuoL0e+73kFC5pag=;
        b=RnIWFIipiCV2U62Nr4xyJ4V7K2sDBkSO3/Xvs+JTVC8HVeK6E2Z+KctQdqMuN/dT98
         FtBsl7Z0NEZIBQp3+PCn3gSw8kfAhgvXp0gMQXPkVH7H4hOzgR5kvTtvyZjh98PK5CQ6
         GhwlL+T62M4LrMHEmhsOc9uMvIiHJxD2slFhE=
X-Forwarded-Encrypted: i=1; AL+hErFqWrAom6lAGwjvU2TfHuP12vBk29+HPfOV9zgNQ6anhzMUAXbYXsKLu2gjErvaGcqgwu4=@vger.kernel.org
X-Received: by 2002:a05:6402:2712:b0:6bd:2ed4:d0f8 with SMTP id 4fb4d7f45d1cf-6c16db2cbe0mr557575a12.41.1796948523660;
        Thu, 10 Dec 2026 16:22:03 -0800 (PST)
X-Received: by 2002:a05:6402:2712:b0:6bd:2ed4:d0f8 with SMTP id
 4fb4d7f45d1cf-6c16db2cbe0mr557548a12.41.1796948523308; Thu, 10 Dec 2026
 16:22:03 -0800 (PST)
X-Mailing-List: bpf@vger.kernel.org
List-Id: <bpf.vger.kernel.org>
List-Post: <mailto:bpf@vger.kernel.org>
List-Help: <mailto:bpf+help@vger.kernel.org>
List-Subscribe: <mailto:bpf+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:bpf+unsubscribe@vger.kernel.org>
List-Owner: <mailto:bpf+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261210165050.3047125-1-bjorn@kernel.org> <20261210165050.3047125-4-bjorn@kernel.org>
In-Reply-To: <20261210165050.3047125-4-bjorn@kernel.org>
From: Michael Chan <michael.chan@broadcom.com>
Date: Thu, 10 Dec 2026 16:21:50 -0800
X-Gm-Features: Aa3M54rwYbeKXiptXaikb0TP_9gHepspV9ST9yTbhGswY3aBBCSj7GUU9u7CHRg
Message-ID: <CACKFLinTzWpvP30+jzt0U_vQPPnd4EiG9t16=zXuDfYSzMK7bw@mail.gmail.com>
Subject: Re: [PATCH net v2 3/3] bnxt_en: Return XDP_TX fragments when freeing
 a TX ring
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
	boundary="00000000000071b7d5066250ae71"

--00000000000071b7d5066250ae71
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

On Thu, Dec 10, 2026 at 8:51=E2=80=AFAM Bj=C3=B6rn T=C3=B6pel <bjorn@kernel=
.org> wrote:
>
> bnxt sends the fragments of a multi-buffer XDP_TX frame from pages of
> the RX page pool, and returns them when the frame completes. With TPH,
> a queue restart, as bnxt_tph_update() does, frees the TX ring, so
> frames still in flight never complete. bnxt_free_one_tx_ring_skbs()
> frees only skbs and XDP_REDIRECT frames, so their fragments stay in
> flight, and the old page pool is never released.
>
> Return the fragments to the page pool of their RX ring. This walk,
> like the one for skbs, must not race with the NAPI completing the same
> frames. The restart walks the TX ring before it disables the NAPI.
> Free only the TX ring while the NAPI runs, as the ring free waits for
> a completion that the NAPI handles. Free the completion ring and walk
> the TX ring once the NAPI is disabled.

Yes, RING_FREE only guarantees that DMA has stopped and it does not
guarantee that NAPI processing has finished.  The patch looks good.
Thanks.

Reviewed-by: Michael Chan <michael.chan@broadcom.com>

--00000000000071b7d5066250ae71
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
MjAyMwIMZh03KTi4m/vsqWZxMA0GCWCGSAFlAwQCAQUAoIHHMC8GCSqGSIb3DQEJBDEiBCDCT5qo
l8ZjbVpSOVblhcHghvGPjk7RtEUVtENerFLzPDAYBgkqhkiG9w0BCQMxCwYJKoZIhvcNAQcBMBwG
CSqGSIb3DQEJBTEPFw0yNjEyMTEwMDIyMDNaMFwGCSqGSIb3DQEJDzFPME0wCwYJYIZIAWUDBAEq
MAsGCWCGSAFlAwQBFjALBglghkgBZQMEAQIwCgYIKoZIhvcNAwcwCwYJKoZIhvcNAQEHMAsGCWCG
SAFlAwQCATANBgkqhkiG9w0BAQEFAASCAQBIS0EmmRcDnemKB2k8ECIHDsAEJW/OfeuntwPcLOOw
B6Gz8KUl0wy6nxmLDtKTFS2P3/CvXyYJTV9gfNrMD718eXzjkgGPt63JdxE084d9mk8y/yz3AZp3
dLY842+XSbkBT/UXKOekjNdzzDgkpj1T0/R0BGI2HC8YaMmcocKIKTjwTMdbs9NcmKkA7MVdF/FJ
wZTHgFwrSICQiHfaXW+ieb2qOy8XHVrVbuNQ+dhxlnZUwrT8t0uWf/MugBsF4kzFo0pr8+xN1IWD
aHCQBWdDLszADt04f6XTVjrEpYr2Yj6lpU0By1+GS6EOoDPJ+ufc6ZVfWL1GTgo4EpBX0A2j
--00000000000071b7d5066250ae71--
