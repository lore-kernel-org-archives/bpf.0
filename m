Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.44
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797356666;
	b=cRBNG7o5ywUIBUIPAamDIBr7T2C+iVMe5zckXHEUPbfw296JENbPm+4gT3+jA4XTQ88J
	 AA0nIq21dksL19XkRrcRD0PxQ4QFrCeq02ywD+J5rThA6qJwZF2kp1L/gZHUGgnkGJxv2
	 crG8YER16zuHOIGFxRQBW0paxi23k1cDVjZucSEZDMafkmZ1CzTx5JQn42oNayyGEwc3z
	 BeEwwBVyy4kCRZ56NFS/wqcBkQOVAuROrNgYzcveTdiclyHmIf7MUNQDVHPsvBmvwm6tL
	 mtEhMlrTekdQkuiiUpyQbp546mVcuvutGgw/X62WvalFAsP2SXE2RA7Bj/yyBLY+cqg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797356666;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Message-ID:Date:MIME-Version:User-Agent:Subject:To:References:
	 Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding;
	bh=V9tSwsu8PvRVwvxzp+n/xW9l82ZvjuWRNWPxPmRZqPU=;
	b=DjPsRJBArcUbeB3BegQdliBdTC6cM+KpsiHYDIX0oTCEnLLTjSWDfmSAqF7Uq5xCO2er
	 zcNZ+vCSvabvb8jpNjpv5D3UmhnVNETS7s/RY0ZKs7qM0Aepp0XW6eGYisVO0yDrEgtmo
	 EkhzaXpEx/1o+jTNkpgBzE1/o3NlCRqwX5/gT2PyemRJztxvJisWI2EDJq/pkEdWJ5k5s
	 cUUyn6X69lPDvlVspKafwlLLZe1reKSPGqgVQ/2CxNXFFobFwA+Wfb4XjNmtPJjGb/WFk
	 qHexFxgB4odsCIL+zeys6GruHPDUIRaAQH8QLlw32WlIAuRTgZ7g0o7Y1t7/uFzK2gA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b="MAzhBn/0";
	arc=none smtp.remote-ip=209.85.221.44
Received: from mail-wr1-f44.google.com (mail-wr1-f44.google.com [209.85.221.44])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 777AC606A31D
	for <bpf@vger.kernel.org>; Tue, 15 Dec 2026 17:44:26 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 777AC606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=MAzhBn/0
Received: by mail-wr1-f44.google.com with SMTP id ffacd0b85a97d-4c4b8e58c9aso792806f8f.0
        for <bpf@vger.kernel.org>; Tue, 15 Dec 2026 09:44:26 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797356665; x=1797961465; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:to:subject:user-agent:mime-version:date
         :message-id:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=V9tSwsu8PvRVwvxzp+n/xW9l82ZvjuWRNWPxPmRZqPU=;
        b=MAzhBn/0rwmK4chIDWa3kC4R04QjJHmeptktvpHMaAaRCFqW5oeogdlCmgpjHnB4d/
         LImfutSIIlbpSZ6jSyiQsGkUff7hhvcM3cSQBlB6K+2DCVCxyDRiHOgVhFh1kfCIb5ei
         LfICi/rQNCCUO+0AKbGiqBtKzymWHTBy4/mvHXUTXokMuTn9u4Sn83j06HPylMn4/rTH
         Vz/Tv20EJllySq+1GnUl+JjSOy6EJBdagLW1f2GZmtsecOEwq1awV+Muu5Cfu6ngq8PI
         Qgmstpj0sEsS8d6pAcCfra+I0LVRCMyVeHvvKg4+yiUNr8ESq3ptGC1qUjY1YnSdf5RX
         LvHg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797356665; x=1797961465;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:to:subject:user-agent:mime-version:date
         :message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=V9tSwsu8PvRVwvxzp+n/xW9l82ZvjuWRNWPxPmRZqPU=;
        b=1J2eMdd6ybeB09V78tlfKej8ht5GNZxf1XxL00Pwy8ZuSMjNgRlz9pzSUZLk8g0YGP
         SjuUIK7Y9DXP07ZfeUxo8lqWLgc3Gg/ANYPdVyfw2IY62/2kuxt0iCvTj2e7G7yBibZY
         O07WZPftSUgCADwNcjQan0VWVO8qWh41L0uoe9lqrUHYqchRpfjU9rFHEqRSYbWGTxc4
         1NV/lIT9U0XQeFCK1PQXAt8AgKb6rV/pEAUazSogT+y4frmmiP+htPzn6tAqkQEBmaf+
         ItBzR67XtZQrWZr2mxTLwNopim5JMlYi+xBnjd+pPtcYUElqIGtyXOpfULMJeDzAlgdz
         t/1g==
X-Forwarded-Encrypted: i=1; AL+hErFl/fpidWXADrPTWqVSI80JN4Nw/IuaUuM9Ib4Urd50H00Mk0S5Zrk3LiH82vBhi8/+ArI=@vger.kernel.org
X-Gm-Message-State: AB4q+uHQG0+thMWKzRtxLDOmYIOxWMGOUw6pLI9GgYAFLiCLUl7Q7Y3f
	hY0jEpcihWjU7GIgWvc8Qoqxf3cfUww2YEf2tSPLkNSXS24ed3quQtPxpW7EUQn5eHA=
X-Gm-Gg: AZFdTZdVU6YvOWXBVBTUhgkOQglSl1hqrX7dQPRgWpdJVgnXh4uHPh+1wKikdiO/hX6
	IDq9S3vBgs7BynTVlyKs3igbDU3jN5Xgz4tqHfNNLRcmgJE3augEWgGSnL9yhPn+/wTg+gwPm1f
	JUaVFSAnQJdSYqtYqIfwYlf26Kz4sCPx7wJWnoQJAIzX6pkMwoktnp/gCVszJdmsFOhNyh29MNL
	e31SanxaVYD31Uwj5YdMYae8E/5osqAAOH4XVxeMc7JnAJrlG7opHLLgJWuSZVsMPCfa6Cazgyz
	kuuU5RPA1W9Fj0SgHh/2G7kblTiZ8dk66r8rbqodTDHNApHUjqUQ7FYBKbDEbFL1KP63+0Y+SaV
	iOSDRhr7lVlh0k+TbvnsTWHXN7NkDpuuKGQi2OcJmG/VfZqq2+udZ56CC2wYyYi3/cT6hL3EpUZ
	//EVJwpbB8jM09nMPl9G8d5+VVyy+sARmeRfEJOAKCP20/sAlGLvGvFcwsIqZgiEcskPTEd0mnx
	QT8bC4sw1yWcNOJKSZs2Ga09w8AaLTcnbbswZfCb45TV1L1x8a1ZhFLno9MY+DM1zxRDmDmRpNM
	rga6e/xLlEKAcdGROrcKYjSm7dfaFgJihRWJSgQmk//cb2ZFmGtLzmZ1nQMQOqb3q/w=
X-Received: by 2002:a05:6000:188e:b0:497:9e2a:b1e with SMTP id ffacd0b85a97d-4e55a8ce61amr19753518f8f.9.1797356664875;
        Tue, 15 Dec 2026 09:44:24 -0800 (PST)
Received: from [192.168.1.107] (122.37.152.10.bcube.co.uk. [152.37.122.10])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4e95f295279sm4538805f8f.50.2026.12.15.09.44.24
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Tue, 15 Dec 2026 09:44:24 -0800 (PST)
Message-ID: <6771c80b-0c4a-41d2-9363-3ad072803591@gmail.com>
Date: Tue, 15 Dec 2026 17:44:23 +0000
X-Mailing-List: bpf@vger.kernel.org
List-Id: <bpf.vger.kernel.org>
List-Post: <mailto:bpf@vger.kernel.org>
List-Help: <mailto:bpf+help@vger.kernel.org>
List-Subscribe: <mailto:bpf+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:bpf+unsubscribe@vger.kernel.org>
List-Owner: <mailto:bpf+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH bpf-next 4/4] selftests/bpf: Test object loads with a
 narrow BPF token
To: sashiko-reviews@lists.linux.dev, bpf@vger.kernel.org
References: <20261215-token_narrow-v1-0-be792d64622b@meta.com>
 <20261215-token_narrow-v1-4-be792d64622b@meta.com>
 <sashiko-outbox-271122@kernel.org>
Content-Language: en-US
From: Mykyta Yatsenko <mykyta.yatsenko5@gmail.com>
In-Reply-To: <sashiko-outbox-271122@kernel.org>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit



On 12/15/26 4:53 PM, sashiko-bot@kernel.org wrote:
> Thank you for your contribution! Sashiko AI review found 1 potential
> issue to consider:
> - [Low] selftests/bpf: missing FEAT_PERCPU_DATA skip in
>   obj_narrow_percpu
> --
> 
> commit fe545c1d83f7aa8cf14dd1006d96590acbb08ed2
> Author: Mykyta Yatsenko <yatsenko@meta.com>
> 
> selftests/bpf: Test object loads with a narrow BPF token
> 
> This commit adds two selftest subtests (obj_narrow_pre_token and
> obj_narrow_percpu) in token.c to verify loading BPF objects with a
> narrow BPF token that only allows CGROUP_SKB egress programs and array
> maps while unprivileged BPF is disabled.
> 
>> diff --git a/tools/testing/selftests/bpf/prog_tests/token.c b/tools/testing/selftests/bpf/prog_tests/token.c
>> index b16b9b4d3d456..c326ee1040dc2 100644
>> --- a/tools/testing/selftests/bpf/prog_tests/token.c
>> +++ b/tools/testing/selftests/bpf/prog_tests/token.c
> 
> [ ... ]
> 
>> @@ -1307,4 +1383,8 @@ void serial_test_token(void)
>>  		if (kptr_restrict_orig[0])
>>  			sysctl_set_or_fail("/proc/sys/kernel/kptr_restrict", NULL, kptr_restrict_orig);
>>  	}
>> +	if (test__start_subtest("obj_narrow_pre_token"))
>> +		subtest_narrow(userns_obj_narrow_pre_token);
>> +	if (test__start_subtest("obj_narrow_percpu"))
>> +		subtest_narrow(userns_obj_narrow_percpu);
>>  }
> 
> [Severity: Low]
> Should obj_narrow_percpu check feat_supported(NULL, FEAT_PERCPU_DATA)
> and call test__skip() when per-CPU global data is unsupported?

yes
> 
> With net.core.bpf_jit_enable=0, per-CPU global data is rejected with
> -ENOTSUPP, yet feat_probe_token() falls back to enum bpf_features in
> vmlinux BTF after -EPERM and treats it as supported.  skb_percpu then
> fails narrow_load instead of skipping, unlike test_global_percpu_data().
> 

