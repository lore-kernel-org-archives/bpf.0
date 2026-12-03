Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.210.174
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796270447;
	b=5AMBuMlRElw+sB+q1njC4mEdndblTKMUnq3AUCQdOPcOShawXEVvFaW94wHj5FPPWuR6
	 jZc3jcErRwfN4WbmWkZyr2/foKH3NtVVSI+rJ85dGn817Hm95JfZ7Pil2cP17mv9B3TJN
	 KxnzpPniWCgM/DKe6NHwGunVYgPEtLIV+FG5H6BuuUWoyR6bmqIpQFqXLfaa8//2vH8Sl
	 84O02YfEWpGbDUYEOK71EMiNnwMzTbSOQHkJzCZQAtmy6n07s7ECkUntuXi3Fm6jDWjnT
	 2WPBjmKjXFYqZff72ML9D3i1EWXWHgiA4RSKVX7Qdcb2Glz6jG/HG68CZf1p448vcdg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796270447;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:Content-Type:Date:
	 Message-Id:From:To:Cc:Subject:In-Reply-To:References:
	 Content-Transfer-Encoding:MIME-Version;
	bh=DEDuujyyiaMvQq7nUBwm+SWNAMu21XWhwFQ5BUPB4YM=;
	b=A0qydvr4VhK8CWSMYnjmH19RYbNhwtTy0tOX3FJJnqPnEl2Y63MmH8BiZIx9mltxkgc7
	 DsVyhwK2a/3P3KfupGBerNJZmRMhDc9oji8Xgr0F3N0mg9uk3siIigN2hTr1HnQhvmSMQ
	 FiDR/Jbbn/pS8DtEHKoHvwCq6qZGb19NEHY0xtLZeL0TB2WDi9T/gwKTX2UE4B+xXzEhT
	 ogt/epcMH9tRhDyNCsIvVrwwEcSWhGGIq55nARCmsfRXltLa8HtYGc6Tc0c8wwQfgIa9v
	 0l3HgrBShs4LqtsA4j1ny77sklZYnbmcbeP0D7f5lOGDoxq1cXf+yS1TKzi4aA+Q15w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=JKBovKYh;
	arc=none smtp.remote-ip=209.85.210.174
Received: from mail-pf1-f174.google.com (mail-pf1-f174.google.com [209.85.210.174])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1F5BC606A33C
	for <bpf@vger.kernel.org>; Thu,  3 Dec 2026 04:00:46 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 1F5BC606A33C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=JKBovKYh
Received: by mail-pf1-f174.google.com with SMTP id d2e1a72fcca58-8a06cc097c7so8214234b3a.0
        for <bpf@vger.kernel.org>; Wed, 02 Dec 2026 20:00:46 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796270446; x=1796875246; darn=vger.kernel.org;
        h=mime-version:content-transfer-encoding:references:in-reply-to
         :subject:cc:to:from:message-id:date:content-type:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=DEDuujyyiaMvQq7nUBwm+SWNAMu21XWhwFQ5BUPB4YM=;
        b=JKBovKYhrfbiVmJibEqKwCEglbdZFsyLp6D04ZauLzxD5PpnbtsQl9glptjiptXP69
         TrqdP8h1fS/fQ6qUOV0SxMW9ilMPBJIzjU9YYI3tFfZPxpu63qrpBshmtD/lcT1WgqSn
         MlXudyrF0h2rdEX/u85RpmIFRJ6Du/hMkTR5s3+yg2N6kTQNWZge+H6r8MJLNOUw87/R
         alCqKogeUdFVv+9D7tOCgrknUiWzzHOt7IcSvsrr4rFC0X7AxBXFonUrTR9vJEtf015q
         sxgx49kEBsud80XEnZIDL9/chVMbQEQwtWcPG2YFF96Idk6x0zv1MgGXXyw955PAIb/8
         4Htg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796270446; x=1796875246;
        h=mime-version:content-transfer-encoding:references:in-reply-to
         :subject:cc:to:from:message-id:date:content-type:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=DEDuujyyiaMvQq7nUBwm+SWNAMu21XWhwFQ5BUPB4YM=;
        b=vzTj9fhNmEWgMd4USEc47dHywA32fa67I8Wa64kO1Go7VNUgsMBQO8apdN55O+StSe
         /lRlkcgjEE0mnVRoA1q1V4h3v4pOPb1Dq40yMNEFJhkWdEfmgGUwPYeyyCFUNTAdduG6
         TsSdJn1xa85TZ2B4gc95i5RbnJNACEKWs5qUupwQtn7j5WDXX+nLT55Xt3wPFsWmCKGs
         FWD5/sheVlhZQ8Cm6CGnJVApQcaEWjCl6HAvOOhhmz6s5LCEwFhfU72w95lmK84aS0Ti
         zm0XI0fV0uRnLJUpwMOimU+DwhaKbNruafL521X9aiWIgLKWvfi5sl6xCLpYYQYhMfwI
         pVNg==
X-Gm-Message-State: APuU4Z+wnkozEN7evXxKnusO2bN3pUh3pe5tojLIR1enwWvf2TueNoLj
	wMiyQRXs0bxy51a/pn2uhjS7msAVl9nj7IoBQPJyTtBL6Q6vQleJdQwk
X-Gm-Gg: AZFdTZeJtt7iD/hzlkRfGi/PcErB3bvhaCPWZ/HDs2TotIUeMBpzyfvkDPrPpaWXU4j
	ZPYT2mtbP6gwT57r6Q8z9RgIGJQrVXwP0UzhHIaveSDNkcjWuIKj7L/DY9STkJWfsQ3fi2reLyg
	CTHxmIc8M7mie3AWDkSWakQgULyzIJ5L78Qn094BwNU3Rkny/fCHPsz6KISRMddv92hnyYZxQv5
	dfBa7s3d8yh4IKqN82bomZXK8plYlyHUw6vGf03784B1z0z40GzvpH1CdvX6kXtYXNsC08u22kc
	rwxy/9yQtC9Qw6u70Szdah6JZpCIw2h23PScVz6pkQEIzcxhFcYRPYZuB4L7oZeH3Snhixy7J//
	0o6loidB1d+ZbJdoGCImpcWoVtGhuzMmorxyfjhiwpDdXWebVhDqNyEi6hmUq/PHvmoM4UAMxMG
	wA01im73uOIrWZN+kjayhdWG3tHXiFJXSIAGiwbyUleUketYhp9l6f5fIsuW44TxHK5oom4ZKq1
	6/y2v3k1eMGUk7ox+qVUYuDBWF/Ie+q2vn+93b2wzQCflR2+l32y5WNeNYiaJeerwEbAiKJHbiF
	hHxeEjme3jZgennw8StmALqF/i+M0F8JwiTlW694WjcnsfMNxNrDrmlprDl53qdG0CkdqoAQYDe
	xTy2ORXg6BWZI5j6WSZOO1R5yZfkXt3POHAsuHeK5Wwv3qWkuzKAuZjsc
X-Received: by 2002:a05:6a00:4391:b0:899:5183:acdb with SMTP id d2e1a72fcca58-8c8796a7efemr38207948b3a.1.1796270446029;
        Wed, 02 Dec 2026 20:00:46 -0800 (PST)
Received: from localhost ([153.61.198.248])
        by smtp.gmail.com with ESMTPSA id d2e1a72fcca58-8c87077a058sm23022108b3a.8.2026.12.02.20.00.45
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Wed, 02 Dec 2026 20:00:45 -0800 (PST)
Content-Type: text/plain; charset=UTF-8
Date: Thu, 03 Dec 2026 04:00:45 +0000
Message-Id: <DNASQAL4SCCB.2FSZNY7167QWD@gmail.com>
From: "Alexei Starovoitov" <alexei.starovoitov@gmail.com>
To: "Tiezhu Yang" <yangtiezhu@loongson.cn>, "Daniel Borkmann"
 <daniel@iogearbox.net>, "Andrii Nakryiko" <andrii@kernel.org>, "Eduard
 Zingerman" <eddyz87@gmail.com>, "Kumar Kartikeya Dwivedi"
 <memxor@gmail.com>
Cc: <bpf@vger.kernel.org>, <loongarch@lists.linux.dev>,
 <linux-kernel@vger.kernel.org>
Subject: Re: [PATCH bpf-next v3 0/4] selftests/bpf: Handle unexpected
 failures on unsupported hardware
In-Reply-To: <cd9c378d-fd48-facb-2190-9e7773f162c9@loongson.cn>
References: <20261116035907.4215-1-yangtiezhu@loongson.cn> <cd9c378d-fd48-facb-2190-9e7773f162c9@loongson.cn>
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

On Mon, Nov 30, 2026 at 05:29 PM Tiezhu Yang <yangtiezhu@loongson.cn> wrote:
> On 11/16/26 11:59 AM, Tiezhu Yang wrote:
>> v3:
>>    - Introduce SKIP_TESTS() as a generic utility to avoid fragile
>>      hardcoded string arrays in test runners.

Every runner still has to call it. The series changes one runner.
More than 20 objects with an arena map go through test_loader.
verifier_arena, verifier_ldsx, verifier_zext, compute_live_registers
and stream fail the same way on 3A5000:

  run_subtest()
    bpf_object__load()              creates all maps of the object
      arena_map_alloc()
        bpf_jit_supports_arena()    false without SCQ, -EOPNOTSUPP

I'm not going to accept any selftest tweaks because loongarch
doesn't support some feature.

pw-bot: cr

