Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=67.231.153.30
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796681587;
	b=RH4h1FLn+5zjWQd9O+1pQKwe6E0dfXfoOekUI41BwjcUy4qCSwYYWLwDhTzuSz4PiyoJ
	 F2/AmupbumpGcsR7/9/OEZqf1m1sbB7PK2ixhnC4cEuYGDtI1gQUyZINivAOOBMw11qgf
	 euaXWdREMA3pgikytjvgqAR+6GM0WPmpEvwXhCn039d6sZ4/Qm76JDtBAlvZFa0a7gkcH
	 y7DDIBwlDPzpBWsVJExObY6hO2yAyXRaT9uqz/jK0WJorrG7el3GZUjCHQNpn09wi1xgm
	 hE9Sy7JZVvph3y2GkbmLCtpHVDzxbM76kVDkBqErJNlkkB3GkXyFQeOiuFp3voLoEow==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796681587;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 X-Google-DKIM-Signature:X-Forwarded-Encrypted:X-Gm-Message-State:
	 X-Gm-Gg:X-Received:X-Received:MIME-Version:References:In-Reply-To:
	 From:Date:X-Gm-Features:Message-ID:Subject:To:Cc:Content-Type:
	 X-Proofpoint-GUID:X-Proofpoint-Spam-Details-Enc:
	 X-Proofpoint-ORIG-GUID:X-Proofpoint-Spam-Info:X-Authority-Analysis:
	 X-Proofpoint-Virus-Version;
	bh=t8wXqYYCDcHVTgXXS8Plac7x2NI4aMysNKLzrqLeI9I=;
	b=xgA3MzOeEA3eH1Zn5nnL+Bk4rOZOi7RsgL7gjE7l3cMdvmFX9KKvWzt3zS9YUr8mbH9e
	 txSqljKGWFNejokKQ2zK9Efrk21VAZgl7nz0v0YxqdE6fXQSvmU/pf70atsm1Awz+eoRx
	 FDs27c42GL3sQ2Vzm2HbNAtshamu98n3lEdWY1C/4PHYIvAvyjJ2I6V4vl0im/nErTTiF
	 63WMLa35BN4jieAjbVYNXKMdYENfkpXcByhBW08USeI98JRIxh40Xnq1YOUt2mD9nA/tK
	 NtgLPk4ImK/zUXNPw7Fthk4iFsYDTm3slKxJ+2KyrgAhCkCRFgZ1UZdYfVBgCqvo0Ag==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=meta.com;
	spf=pass smtp.mailfrom=meta.com;
	dkim=pass header.d=meta.com header.i=@meta.com header.a=rsa-sha256 header.s=pps82601-s2048-2026-q3 header.b=GH47OoMo;
	arc=pass header.oldest-pass=0 smtp.remote-ip=67.231.153.30
Received: from mx0b-00082601.pphosted.com (mx0b-00082601.pphosted.com [67.231.153.30])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id EDB6C606A68B
	for <bpf@vger.kernel.org>; Mon,  7 Dec 2026 22:13:06 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org EDB6C606A68B
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=meta.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=meta.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=meta.com header.i=@meta.com header.a=rsa-sha256 header.s=pps82601-s2048-2026-q3 header.b=GH47OoMo
Received: from pps.filterd (m0528006.ppops.net [127.0.0.1])
	by mx0a-00082601.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B7JVucS4077568
	for <bpf@vger.kernel.org>; Mon, 7 Dec 2026 14:13:06 -0800
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=meta.com; h=cc
	:content-type:date:from:in-reply-to:message-id:mime-version
	:references:subject:to; s=pps82601-s2048-2026-q3; bh=t8wXqYYCDcH
	VTgXXS8Plac7x2NI4aMysNKLzrqLeI9I=; b=GH47OoMoth+o9imKuBvRvo8LiDo
	+s5iby9ddhilKzYbVLtBcpkrWmxSUgBUBnUJM5E5fRrR2mqkznxur0DyhrwixkEf
	crwcD8a+cvpXHkWgMsfxcAvBzbLHRcUyLdCVks7v7ygiWuOOa7rTt2aPxlhVn3JO
	QtdU1iTD4peBRwSaY5ZNijW8hlAe/yHnP619ggufAMltT2aM6Hn+McVqRchjsig+
	glGq7eIbai8lLt8rl2PP4dUS5zDTnyZeSyBJ7BkxSfuAYHcaxpZnQHAg4kcoAfjZ
	3lZXC+sco7mByzHkK5loRfDCVbLtq9D73CPLO7SdxLeeQ+uq2B31CZ2/F3Q==
Received: from mail-pf1-f198.google.com (mail-pf1-f198.google.com [209.85.210.198])
	by mx0a-00082601.pphosted.com (PPS) with ESMTPS id 4jd44nhshp-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <bpf@vger.kernel.org>; Mon, 07 Dec 2026 14:13:05 -0800 (PST)
Received: by mail-pf1-f198.google.com with SMTP id d2e1a72fcca58-8e28c8219d9so953554b3a.2
        for <bpf@vger.kernel.org>; Mon, 07 Dec 2026 14:13:05 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796681585; cv=none;
        d=google.com; s=arc-20260327;
        b=nW6ck8AoPocuwTrgyg0VDJWwppaHQf//ecShbXpGnBJ8fhzbvZX/VNJh0x0qCo+XeT
         4GctWalR/LMKSmx9HbjPG6JTAUVRTEPrsqJvKh7KaRqCqUmljC1W/bZFm+wht+pLC18k
         islWiX5o8ZrRJUEXi4hiwccqZod9f6TFS92sJ9lEd9gikbcfe5hWerLPaTJwxTuv2tr2
         U1wzPVXJXN7rS+AzIOqedK/ZplqbdrMFuCFEz3UzWLT5hnSUzzjmXbYqQXSvQwRrS7oI
         Utem9vxpdlKiaKkrsZeBhwoksZ6+yqBTsmrP9Oq+H1jXhSdiy0u9qY0daHREArboG/ej
         RsAg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=cc:to:subject:message-id:date:from:in-reply-to:references
         :mime-version;
        bh=t8wXqYYCDcHVTgXXS8Plac7x2NI4aMysNKLzrqLeI9I=;
        fh=7Cmha+6+eDqgilKlQVfT9B7gJBrWZswlGfEZfutuurQ=;
        b=LbuaahUtmqajHgK9K8LJvx0pQrmH4ihCX3s8xSeJxBwWBc/UPtO5Ns2gbkBCORRQAw
         V1rRBSKrHCpZD6z7Qu5ZBGGXI8JvhoEpiJeW1VQxBnTkNMUPO1Q9SUlsMHfGB/XPbQ0d
         WKF0MIK75ZBiaMSiZu6/yljLm6qtRkn/nw2zy7ulNnF9EKQ4ScU+JgjauRcjxyRxvGKT
         6euSqXYfIfjCHgh5LID0C+t5krmvauTn+THfadZBzgtwO9oAA2Pr3MsO2Tit4S9bTRjF
         cYclL65Gdgr5iMtn05pdnCVR5EJIkOR2oA+GdPhgJqhnfOC0twEkZ8UGPpLzFS/1AFRs
         vOQQ==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796681585; x=1797286385;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=t8wXqYYCDcHVTgXXS8Plac7x2NI4aMysNKLzrqLeI9I=;
        b=q3SJ7b8zpxZegkBdOwwELQ//PpjWwayvqLLi7llyDFTIPSMUu07OQes2nRRU2n7DXD
         nvrz/Z/virFGKagKCpmfrIuDcRXlOiMjO6K8PxwyIzZcgz7XM812nKCvCgVHoXyWhiVD
         blIJ/KbdAVO6UB2eGuWN3HE9dUfx92sBWyzTmq5wN2Z6eCQU+tajdrGq39UaBESv2oQR
         mGuqTvDYbyHScMZnJyfMwxR2h2s/2Gz+OtUYZu5NzQNRhTHbCaCALVJp/0H1AzFuhLBC
         O9kGiqUVaFwo2qxUxXTsp9SMUjAmk3CW1TV+89yCLCVocfRIYsoGRUsxeHXDVRJMcucE
         oMSg==
X-Forwarded-Encrypted: i=1; AL+hErExYiZ26PTRR0F7xxdJz2saJ73N7NFemaxM0xP7yl5qaex9SxXYlKag/icW52V1ItLiFho=@vger.kernel.org
X-Gm-Message-State: APuU4Z/dQjZ4aFMZzDaO8CWIowGt6xbGB0AygsXAcwGb0eTjkL7u3z6C
	vkkTaM83fnUNUtigJ0yWrWjW9dWjNZWX8YK5Yl3G1idk1/MamAVkebL3LPSVhP0Wfath0AJRUDy
	B8GAT3fQqTViX+wm/6eYIXfsF9+Fp1VujtnlF63WIIHDfuwcJgUxOymtNjN/gAd/+HhiOnS+Jh5
	gI0IswQlnvYe4Qf2rK5j/POhT5hvg=
X-Gm-Gg: AZFdTZemHGvBQPyRwWPghqrBl0wV9u/qD01E5+mq11RjKik3YsodLao8RTZCWJlLUGD
	RcsP+sWmJdIQOY44dYshLdOSbHj1LeU+C5CYcCxDXj0JU2waTSfqsC8h1wt3EiYrqhMc+BYDhUO
	V10xFQBLLqqm2TkAhr+PAS3qtbCyET1L5B+WckNY/KUQ8bMaEFyyJwQkOzK7y0/NIXy+w0IZUBU
	4trxI5tDjt3GovAE1nGz3otIMyVKqYf9oMr0ALXKfk2rgHVGJE=
X-Received: by 2002:a05:6a00:448a:b0:874:705d:f659 with SMTP id d2e1a72fcca58-8de2dd004e9mr10755777b3a.39.1796681584947;
        Mon, 07 Dec 2026 14:13:04 -0800 (PST)
X-Received: by 2002:a05:6a00:448a:b0:874:705d:f659 with SMTP id
 d2e1a72fcca58-8de2dd004e9mr10755753b3a.39.1796681584453; Mon, 07 Dec 2026
 14:13:04 -0800 (PST)
X-Mailing-List: bpf@vger.kernel.org
List-Id: <bpf.vger.kernel.org>
List-Post: <mailto:bpf@vger.kernel.org>
List-Help: <mailto:bpf+help@vger.kernel.org>
List-Subscribe: <mailto:bpf+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:bpf+unsubscribe@vger.kernel.org>
List-Owner: <mailto:bpf+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261124221758.3230929-1-toddfreed@meta.com> <20261124221758.3230929-6-toddfreed@meta.com>
 <sashiko-outbox-234240@kernel.org>
In-Reply-To: <sashiko-outbox-234240@kernel.org>
From: Todd Bert Freed <toddfreed@meta.com>
Date: Mon, 7 Dec 2026 14:12:52 -0800
X-Gm-Features: Aa3M54ry1x8atUJQlTXfNppHfh1QbIVh2pnKqaHczfdFn2hN8KIK7DzFuSBjK9w
Message-ID: <CADh2yMwB8XMWA9eEPHC5azH715uYVrs755ZrM5t4=44r8sehNw@mail.gmail.com>
Subject: Re: [PATCH net-next v3 05/12] net: add METADATA_PSP dst to carry a
 psp association on an skb
To: sashiko-reviews@lists.linux.dev
Cc: linux-rdma@vger.kernel.org, bpf@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"
X-Proofpoint-GUID: ZGZ1uVDay52JLi2WFgoNux_cbaANWwWZ
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjA3MDA3OCBTYWx0ZWRfX2/SQ4PbdBsqY
 6aNB7BiWdcreBwB2ee//8DjJDfyYvybfPjRm6Ve4LH0sbwPWZUxYEHWivd277nOaJo9a0IWPhY0
 QMYampS6doggCIFYCpQI2MmsR4TMDLHFulc3bCXDYL2pjvDex8Lq1cXQJXJRlNXaXBZAawCqQSh
 IZs5q1Qly0nzPbyXvSTg4tlh7laPuk809SO/QE5G51UfENIgJ/1cJTIGU2dpHsjjSBDEPLcQHFO
 XgTU3YY9jWK4aKlSC7H3pHYv4zQdVK0M7THLhj6eheDNKB5JmZkGnLjHE/k1oiib9Y6/LZPqqmJ
 kvyPGyro8BIu8JGskzav1zDIz7UHRmL+A8EnB7C1fdKLMPKprXiqpNwztLnOD1oxpCKC2dOV22A
 ime2TgxjCqGJQfepx3pYfzpYRj5ico5pXOGe9eTVt8uFk+IXCP0bKbPnBxW4AMk3geyuTPUMiOE
 pUS4ew6YnKtzsF/fDLg==
X-Proofpoint-ORIG-GUID: ZGZ1uVDay52JLi2WFgoNux_cbaANWwWZ
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjA3MDA3OCBTYWx0ZWRfX7tMRaFvSvywJ
 wNiKdvQXnKu+tPsI3lCXXd0pZXjlIfCTcbTIV9TtQDPVWC+hG6Vrh6ZWS4XsTXi7QwpN0y0tYSo
 o1OW3FjSwpLMJaxO4JhrPm0bKaQVkQE=
X-Authority-Analysis: v=2.4 cv=WJzqzXsR c=1 sm=1 tr=0 ts=6b172f71 cx=c_pps
 a=m5Vt/hrsBiPMCU0y4gIsQw==:117 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=7x6HtfJdh03M6CCDgxCd:22 a=kkcUborcUVj0H7zxAXTl:22
 a=vqANru5fHli3wIeMlGMA:9 a=QEXdDO2ut3YA:10 a=IoOABgeZipijB_acs4fv:22
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-07_04,2026-12-07_02,2025-10-01_01

> [Severity: Medium]
> Can a packet carrying a METADATA_PSP dst bypass sk_validate_xmit_skb() if
> it is requeued onto q->gso_skb after initial validation?
>
> If psp_dev_unregister() runs while the skb is parked in q->gso_skb (or
> skb->sk gains its own encryption offload), the subsequent
> sch_direct_xmit() call skips validate_xmit_skb_list() and hands the skb
> directly to ndo_start_xmit(), where the driver (such as
> mlx5e_psp_set_state()) retrieves pas via psp_skb_get_assoc_rcu() and reads
> a destroyed hardware encryption key ID from pas->drv_data.

I agree that this looks possible. It isn't specific to socket-less PSP though.
The packets of PSP and kTLS sockets take this path, too. This series doesn't
try to address it.

Also, I was unable to reproduce this on mlx5 (what I am testing with), and I
think it's impossible there. mlx5 unregisters the PSP device in
mlx5e_nic_disable(), after mlx5e_close_locked() has stopped TX queues, and
dev_deactivate(true) resets the qdisc and purges q->gso_skb.

I have not tried to repro with other drivers.

-Todd
