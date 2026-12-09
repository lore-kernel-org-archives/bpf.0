Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.219.42
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796804602;
	b=DYtIqV5i54J0+bX0AF/LVea5DGcAMGz7VIYThjusrMUHH0uQeV/18zu/lSOlrJ0it++O
	 yufR39Ckpt1JpI4A+3V9iCB7O8i0DkpQh6tTWKeVbYLX+mcj/xMGCSw+4e0MILJNRjhAf
	 BItvRuyhj3/cyepxof11Qyg/PJfEX6FymQYZc9UwoVpnJDsJ540aTlX50HqaQHxPS33A8
	 EKhbubxFUodAcwTaxNqk+ljC4PKboC74niSt+d21z+v504gRLZJae8m0McEi/zqJWXZDZ
	 Ej9v2u0Pc1RgyrSUArV48aF4A4asQL1jlPtXAEX+QzqIxxLqiAuHKAqtPltE5e2PrYQ==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796804602;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Received:MIME-Version:Received:Received:In-Reply-To:References:From:
	 Date:X-Gm-Features:Message-ID:Subject:To:Cc:Content-Type;
	bh=g/9RMDqDWX9+OMT6q61BrVx8oyCRs0tI3KhF5pYIVbo=;
	b=mhWaaKAOMCW1Cx/FPU/jx2WJQUAAPuNGqE4cdFz+IyFNlX1vKyL+FD0vCHSNtJStObGO
	 7iXKG4r+gTsPIgk3Y3wJs7jXdHNh/i30I9RvRUJxBs8ayWvHxl3cEOYQLNe0w9/9nVnzx
	 VK7lYcAy2VD5IyUoD2GOGH3KxkuqLgwn0beeViARNbHN/Ia4DLeqgtczT4uLDnBItf8dx
	 5jqAG34STehfLVtqBKlDyFFeEEGOH8/eGWgW0+WHPTs7rL7nYagdBSDCn6gSzOYpqfOZG
	 JIRGMMXxuNVnRsGqQ+gdms5MIvTQB46GfH6KNzuBC8VMhe+4I96dPo1q8Dz+bszz4zw==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b="zkGtxL/R";
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.219.42
Received: from mail-qv1-f42.google.com (mail-qv1-f42.google.com [209.85.219.42])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 54D08606A339
	for <bpf@vger.kernel.org>; Wed,  9 Dec 2026 08:23:22 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 54D08606A339
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=zkGtxL/R
Received: by mail-qv1-f42.google.com with SMTP id 6a1803df08f44-921d1820958so20872456d6.1
        for <bpf@vger.kernel.org>; Wed, 09 Dec 2026 00:23:22 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796804601; cv=none;
        d=google.com; s=arc-20260327;
        b=Kv9dX01EnvidJ4uoXOv/CRuE5GI/e+G5dGVyUu4E6el61KPYVNvuHIsRxvHl5l6MmJ
         SAQhT+ismpLPjWA1SmVyqCp7xSn3BWcYGY0hE5FQ8YBdK/rYY4r31oEhoGIb9FqVN4uH
         MqK1MYphebsBQpP2ObzRM+PfLpK7dQQZBqBPxI5+REOFpRFBz3dHu6iVxYmNXrwN+0ln
         fHhROOGyhuXry9h76RbrL+edRs0fkvbLgMdPsEHXuJd0hVKRIAPZlVMG5BngopBJNqKG
         0FtQ/v1Na8O6J6Ag5xLxOzJcrewgTxJQWbKNyaO3e4c+ODph+cxE11kbrq3y9fw8wguN
         0cqg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=cc:to:subject:message-id:date:from:references:in-reply-to
         :mime-version:dkim-signature;
        bh=g/9RMDqDWX9+OMT6q61BrVx8oyCRs0tI3KhF5pYIVbo=;
        fh=8biOvDALflCGVgze3/aaptk7iMLilN8uXst/WNJze/A=;
        b=VveNg614axpM8OYyu9pCCPCfVfxmBl4qS18k9ptYfNLMf3WJyLRHyIhZQYEljGst+i
         6Vo9toU0t0mp4+H/gmoOzteSUJsZKWH9CrOIojv16y+TfwfwODkFBU/9+EOZUmag/oW0
         1COwimZ2LjugS9jvKHsXfnpTFDWeZgrFqm9NhbxTlFxzuR3jSnvaTtDPGznvpFx3ufW5
         em6dDEjIjJzVzLP9osDqOEGjPpUP8SuOQf8bkQu0ibvbCtKF62BWJDEPOdvWpvuRp2OP
         FD2YV8cHOFSCUqVp4DAG9Gvc2zsA710TmD7R7iTtt9nynlMqOSt9/uKjhHRqqCc0gTVF
         5/xQ==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796804601; x=1797409401; darn=vger.kernel.org;
        h=content-type:cc:to:subject:message-id:date:from:references
         :in-reply-to:mime-version:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=g/9RMDqDWX9+OMT6q61BrVx8oyCRs0tI3KhF5pYIVbo=;
        b=zkGtxL/REtrhEvTwm3NfdBJGbYLfnkvx6uLDMAyaftElguMP05AOo+ZxgZKSp5/Qtt
         igZvpgSO1dYWNH86VH/8G9q0qhPpvqr68DzR7lcbRZ6hUdk20NjQEOsosuQqq8wLPJ1f
         ILq7Q2rWj1wqu1gB8D8Lth7pm7dWWSyroDs7CdIJU3wyp1TL7c0dTyFfd4vkXUja6m+g
         I+wlnd9rVCJN9+0Ecd5ydnSdw7PXbTNktnELWy0S0rGicTfS9CWDbKAYFEVV+WYzxSHf
         kUJXVOvqeRl3VDeAvjatowg+sCUjsRILsJapq27FkFmp+gKq3b3n5pEFeZwrg7gtyqSu
         hixg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796804601; x=1797409401;
        h=content-type:cc:to:subject:message-id:date:from:references
         :in-reply-to:mime-version:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=g/9RMDqDWX9+OMT6q61BrVx8oyCRs0tI3KhF5pYIVbo=;
        b=uSGsLuoMnf8fmN3pkV9D8lldCax6aRvd+TPEyI4/G1SYfAtKwlFyNwAdrjbR2XOMox
         Y/c7yMB3M57LMzUanAKw4fdPuQFB1Vijs7V4sPUjLTUqtvVn4fD2wgoUx5wojDDuiUj0
         /w2aVi8M4rGvyr4DV8PjHcDVonwJSGciDwTjQ76+3x2p33RTW19jqW+m/+BKGG9jMrYY
         iivJyKKfuFSb6zVtTMsXBSLZseXMD0431T6DB+29QA53SyE+kXSqcqVQKoZxwFuT+NhR
         PTyrUhu0BsZwOZ8PKTd1lZB2qMnneaO2LumABMN6DwiVal/9NS9GzRIxlJzRWPxsrKx/
         d5dg==
X-Forwarded-Encrypted: i=1; AL+hErGX/2KFedhCaMIFcNOjfj4Vj3oI1XAKgTFB+GLD0MASjL8FXIj9oD8Uq564hkYiHPM4y0c=@vger.kernel.org
X-Gm-Message-State: AB4q+uFe3e9e+nfK9n9OQupxAJmUA8CsiwFEdDxCEoIokQ+arA+vrfMo
	teWi3FVNRKu9f4YMwWiQa5iNmVT4yc6+45iTJSlfz5hU3DSJQ/VGrQCyEXSXtX9TQ0tlnL026J0
	MiRCsgQje9t76i2PxbtVMviZSugRJB2s=
X-Gm-Gg: AZFdTZfNIz5ewm6QOByjrlomflz5n18ApCO5eT8gf0Pz7wl5n+5+P57lX8AKYSnRBr2
	4UhLOxBUOGG8PKhNlFPx/423G8uybKwrhsq9cYUyamIi13Wmsn8CO0gh1x/OSAXQknP8kZeFqZH
	neaXt1QawhFs4bn4e/h2FKGKzx5dh6eyXZqhT9mkO6UgkFUERdFuVaNmlfV+ZN0QaEWEHPZVdub
	jGOXk2FNwE/pD5w+DxVY3Tp9YQWx4CDwPOpnE743t+hTUinLj6Qff6yIfURTnw7e+qTtpEaeJ0z
	OXzs7cp/aeJaFRbp2BKO+HgGXWdGacTo3GngiILP3XDR3vsL3ZRNkgxY5DsfrxsG7qjrwRR4g0W
	AZtuo1HDC8UgCCXqvZIXxV3zS1lMOoC0D8PMU
X-Received: by 2002:a05:6214:5c47:b0:921:8254:7a84 with SMTP id
 6a1803df08f44-923b49f4eebmr66080916d6.23.1796804601240; Wed, 09 Dec 2026
 00:23:21 -0800 (PST)
Received: from 77377267392 named unknown by gmailapi.google.com with HTTPREST;
 Wed, 9 Dec 2026 08:23:20 +0000
Received: from 77377267392 named unknown by gmailapi.google.com with HTTPREST;
 Wed, 9 Dec 2026 03:21:55 -0500
X-Mailing-List: bpf@vger.kernel.org
List-Id: <bpf.vger.kernel.org>
List-Post: <mailto:bpf@vger.kernel.org>
List-Help: <mailto:bpf+help@vger.kernel.org>
List-Subscribe: <mailto:bpf+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:bpf+unsubscribe@vger.kernel.org>
List-Owner: <mailto:bpf+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Received: from 77377267392	named unknown	by gmailapi.google.com	with HTTPREST;
 Wed, 9 Dec 2026 00:19:23 -0800
Received: from 77377267392	named unknown	by gmailapi.google.com	with HTTPREST;
 Wed, 9 Dec 2026 03:19:14 -0500
In-Reply-To: <CANgfPd-DjaKf+RQ76GNi6WfiuY=2n_DryM=ohXXPyPQuW9by4A@mail.gmail.com>
References: <20261202210415.517651-1-bgardon@google.com> <DNAPERZSY84G.2RL1GJAU48RG9@gmail.com>
 <CANgfPd9sWf=mGENbBR=UQ8QhDYrR4Th2msezS3g0sL04O0mRng@mail.gmail.com>
 <DNBMLKXS06SC.77S9LNUVAOAP@gmail.com> <179655145461.76477.1081548912221408111@gmail.com>
 <CANgfPd_m5XYR+sM4TMEioqHjGqKafH-84UMuf0yf-LovYf+KQw@mail.gmail.com>
 <CAD1ZK4bAKtbzHf48-DAYHSMB6so8nXb1YuwxpEw58ONLy66S7A@mail.gmail.com> <CANgfPd-DjaKf+RQ76GNi6WfiuY=2n_DryM=ohXXPyPQuW9by4A@mail.gmail.com>
From: Lian Wang <lianux.mm@gmail.com>
Date: Wed, 9 Dec 2026 08:23:20 +0000
X-Gm-Features: Aa3M54qVmbytX6ZZwlvbBgOju6TBQTZFtlJsoc3jeAovXdkxx_j1h3F-tdrMW-8
Message-ID: <CAD1ZK4a7gun4xBRWJxZzy+AenygODivfJ4kb8_=V6rpnr9bPBQ@mail.gmail.com>
Subject: Re: [PATCH bpf-next v4 00/17] mm: BPF OOM
To: Ben Gardon <bgardon@google.com>
Cc: Alexei Starovoitov <alexei.starovoitov@gmail.com>, Roman Gushchin <roman.gushchin@linux.dev>, 
	bpf@vger.kernel.org, linux-mm@kvack.org, cgroups@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"

Hi Ben,

> That would give us a minimal base from which to collaborate, and then
> we can add:

Thanks for laying this out. The watermark check, cgroup allowlist and
PID-based OOM handler make sense to me as a starting point. We'd be
happy to help review and test all three as the next revision comes
together.

We'd also like to work with you on the follow-up patches. For victim
selection, we can use our mix of batch and latency-sensitive jobs to
try out policies based on memory use, oom_score_adj, age and NUMA
locality. We can also help implement and test batched kills to get back
above the watermark, a better estimate of free memory than NR_FREE_PAGES,
and a polling interval that adapts to memory pressure.

> 5. The constraint you mentioned about keeping the OOM within a selected cgroup
> 6. The test you offered

I'll start on these two this weekend, using your v4 series as the base.
I'll prototype the cgroup constraint and write a selftest that checks
the sibling's tasks survive if the selected batch task exits or moves
into that sibling before the OOM is handled. I'll share the code and
test results here so we can work through the details together.

Thanks,
Lian Wang
