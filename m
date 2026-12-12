Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.44
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797080729;
	b=givLh+6UrzPI25J3EGHFOLz4I/kZ9lqy4uVZk18jRceA+8JCRAjNhxOtuT6CgkeGeLcB
	 bmDLZTsC10o6OA4nTrP29VQXHpJN76KYyBQ5K+VVmQBkzh3epyHAieZhJiTqh7HUdeXy0
	 K/SJk9katDHB2mLYy5yqgENRF76o2OzV95rBEacN1qub7nZ+Ox2frHinO5yTnX3V772TF
	 cY8QLYo/c6FtS4I3YEGQAEmVz5wtBX4eMhJC/SyJgef5wcNuMhh4v6KY7WIdAbFhGS7Dr
	 Jg6m8HmiCCggKNz+Z2jRhYJAKVG+2A6gYRpwMtzrdPdhKqyvy+Vz6jJTJPVcnQCQUig==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797080729;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Message-ID:Date:MIME-Version:User-Agent:Subject:Content-Language:From:
	 To:Cc:References:In-Reply-To:Content-Type:Content-Transfer-Encoding;
	bh=HyU4rC6W9FnF2aTO/R49Thd22fOong0S1eVI7AX/poo=;
	b=v6HKncfdrKQSFnK1DXM7LZPYLTYsP8cumN/HJ69SknPiJNm2hH789vlnAKVjItPjePlA
	 UYV23gKX45Yf17sHg8fiMNLuxvSE81HqfpyclnvgoYUNMW2qvaAMo7fa5uPQWi6cMbnnY
	 XM4qZSiFewW81eXeYOFA5FbS85v4jnm1teDFmKGMxkamWApDIoXXeIR/5O8mdvTKY7Gni
	 lIm+avXIj/N+0Z5fpOqH5Rzas7g0J69MQKiH0KTx91nJlb+tJCca3bZFZTwhE43B9O2y/
	 c1j56AHXVQP1mvZr1eb9UppWjJZ3apSBJ1UAaQAd3U9wXZlSCdCCJMRuXwBpbNJxgxQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=blackwall.org;
	spf=none smtp.mailfrom=blackwall.org;
	dkim=pass header.d=blackwall.org header.i=@blackwall.org header.a=rsa-sha256 header.s=google header.b=cTlp0+h2;
	arc=none smtp.remote-ip=209.85.128.44
Received: from mail-wm1-f44.google.com (mail-wm1-f44.google.com [209.85.128.44])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 28B74606A31A
	for <bpf@vger.kernel.org>; Sat, 12 Dec 2026 13:05:28 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 28B74606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=blackwall.org
Authentication-Results: smtp.subspace.kernel.org; spf=none smtp.mailfrom=blackwall.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=blackwall.org header.i=@blackwall.org header.a=rsa-sha256 header.s=google header.b=cTlp0+h2
Received: by mail-wm1-f44.google.com with SMTP id 5b1f17b1804b1-49d05d51553so12850165e9.2
        for <bpf@vger.kernel.org>; Sat, 12 Dec 2026 05:05:28 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=blackwall.org; s=google; t=1797080727; x=1797685527; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:references:cc:to
         :from:content-language:subject:user-agent:mime-version:date
         :message-id:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=HyU4rC6W9FnF2aTO/R49Thd22fOong0S1eVI7AX/poo=;
        b=cTlp0+h2jx3u2oS245SbCfGgTWqluABVVkGFlhQUlMtUWR8fL8wPTm1knX/OZdqzKy
         eIYLkUugv7PQsmCETWlE90lpkwJnHgrZqUCwC/wvFQRwjt8LMDn9sM81+wfWZkXmhV0S
         qZlv+NJNKiRb6+waT0GFTbskA0hfLk+cpTrWw2soruWta/5MHUjygrQy6NKbztyDbzKj
         A3qcbQY4tF1CAduDD01lBWszh7XV8u0T0L4inHf3vlywfWn9pRNeKpNXmFl0dWplL2sL
         x9PAzsHiX99bc6wG1GccF629bfaLOsWHAYbFV7R/teibbpc1zfYcNighzKQb5xNYqIjb
         xiWA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797080727; x=1797685527;
        h=content-transfer-encoding:content-type:in-reply-to:references:cc:to
         :from:content-language:subject:user-agent:mime-version:date
         :message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=HyU4rC6W9FnF2aTO/R49Thd22fOong0S1eVI7AX/poo=;
        b=pwhqs7snbyV7fkgoe3enqPrvWFStU0IksPwYMQ/d9oyMBLxvuFsiXnRoOgHACeqraY
         KyXYKwbGLPIwIfW/qfk6Zry/fzAk3oOAInsWgYTIocIoAsVpYqMxIAqw7n0loca0z6y4
         3V8mN+pcOcIaNnYCP0ekJMFpUrjW15MmgYgMm5q37IVvXZ5RNaY/YHN3q+6lXMfIitZV
         g0hcZeqeJLVq092TA/C56MC7yYdXEZV0xy31Dl3MRZuIQD9SaSuiEzUNAVH2P4O2e57O
         iDvRFzyybv3dLNxxJ4IS7bkGmNANtD+Nx000Uiu8IVVGeRxFRt+3C5VCpfsTHYc09OcX
         q6rw==
X-Forwarded-Encrypted: i=1; AL+hErHUsa/z2tygNf8OQ3AiSNLw6keaABOs72UrQcAxQpxNaIpX/4zNpEwfXp5zd5/a4sG6Sws=@vger.kernel.org
X-Gm-Message-State: APuU4Z9LKBze/7s5IpXDokcohv2c7+fgHPrKaxtievmetSl3xEGdhEUK
	7yzrgbx6ATjX5umPYaF5QsU3hbHqkGonce1Zd1tRyJICuU/+3/C2W0hw+wceVVYi/sA=
X-Gm-Gg: AZFdTZcrT0Pq0oUZnRWoGx91bZ/5rSPDX4lYvcea/vINsgt2Afj35naNXQ6txv3f+f9
	Qsb8riQCOdIaRfAjqTMFKhyyOTCg7vgPEsviJpGE/QO3KtdAuMaSNbmiQSAoqAHbMBDpbIEz6Ue
	Zoa2USSGy/OszIbqup54a1QiY92Q0h+cXrv3BYN7yijaJYQ0ieXmAr4X90FzLTC8WS7m8s0GHfp
	4mSCpwGy5LRM+vNs1JtwAbvRXgmal9GZ5Os/CKRsOBKiGmVpHXJEDw4YsQzUJOVbZYZ+X3l3+fZ
	otO5sGcPBNtCBp5YUaTPyLqHnCWvarAt4X7OlPPa0Q8oqUrJEgfbdnmllYl/+BmFcRcTGUIEmzE
	IX2AE+zyjB4IQ1DnQ1Lr8xtYRkCL86Ug7wFyuUKedQA7WBBAyoYJAYxzkFxWMZ0K2Y8mhhuH6a9
	/DFjjNYwcnGAds2++IhQJRZYvSCZfsukCo5Jq9AGMSkOPG/tztCDFIktvkuaZDAT3qAOfBmX2fh
	KukssProkMNhgr2iyurxzxxvYADatv4fILde5lA5d/Co/gI/YwzSZN4sEXiXKky6OTm2DfFf5a0
	+yWx4+h5O2bfmovEf/o4opaJwB22Btyw2LItshxVJspaKFAf2HMGULBI0hmm
X-Received: by 2002:a05:600c:4f83:b0:4bb:6c71:b269 with SMTP id 5b1f17b1804b1-4bc368d900amr17798425e9.28.1797080726694;
        Sat, 12 Dec 2026 05:05:26 -0800 (PST)
Received: from [192.168.0.161] (78-154-14-127.ip.btc-net.bg. [78.154.14.127])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bc2a4d8dacsm111119315e9.15.2026.12.12.05.05.25
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Sat, 12 Dec 2026 05:05:26 -0800 (PST)
Message-ID: <ae4fe65c-5c7f-4165-934a-93243ed16d7b@blackwall.org>
Date: Sat, 12 Dec 2026 15:05:25 +0200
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
Subject: Re: [PATCH bpf-next 02/15] net: track XDP activity through the
 installed program
Content-Language: en-US, bg
From: Nikolay Aleksandrov <razor@blackwall.org>
To: Alexei Starovoitov <alexei.starovoitov@gmail.com>, bpf@vger.kernel.org
Cc: Daniel Borkmann <daniel@iogearbox.net>, Jakub Kicinski <kuba@kernel.org>,
 Jesper Dangaard Brouer <hawk@kernel.org>,
 Stanislav Fomichev <sdf@fomichev.me>,
 Kumar Kartikeya Dwivedi <memxor@gmail.com>, Mykola Lysenko
 <mykolal@meta.com>, Willem de Bruijn <willemb@google.com>,
 Paolo Abeni <pabeni@redhat.com>, netdev@vger.kernel.org
References: <20261211123044.4037985-1-razor@blackwall.org>
 <20261211123044.4037985-3-razor@blackwall.org>
 <DNI7Q9JEWZ0N.2N99E4SQKRC0C@gmail.com>
 <d531f323-f2b3-4f7a-8fc8-579b433bb745@blackwall.org>
In-Reply-To: <d531f323-f2b3-4f7a-8fc8-579b433bb745@blackwall.org>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 8bit

On 12/12/2026 00:00, Nikolay Aleksandrov wrote:
> On 11/12/2026 23:14, Alexei Starovoitov wrote:
>> On Fri, Dec 11, 2026 at 04:30 AM Nikolay Aleksandrov <razor@blackwall.org> wrote:
>>> A later patch installs a wrapper program in the driver or in
>>> dev->xdp_prog, while the legacy program stays in dev->xdp_state. Use
>>
>> This conflicts with Jakub's
>> commit f564749b3b26 ("net: record XDP programs propagated to lower devices")
>> in net-next. There netif_xdp_propagate() does this for a bond slave:
>>
>>    dev_xdp_set_prog(dev, XDP_MODE_DRV, bpf->prog);
>>
>> So the wrapper of the bond becomes the legacy prog of the slave.
>> The query in patch 10 will report it with prog ID 0.
>>
>> Also dev_xdp_attach() in net-next refuses generic XDP on non-Ethernet
>> devices.
> 
> Thanks, both are in net-next but not yet in bpf next which this is
> based on. I'll rebase on top of them. The lower will register the
> shared wrapper entry in the dispatcher and won't report a propagated
> wrapper as a legacy prog and the eth check moves into dev_xdp_validate
> so multi links get it too.

I resolved 2 out of the 3 conflicts, but there is one that just needs net-next.
The series conflicts textually with Jakub's XDP propagate changes in net-next
(63e4bfec2cd7, 390095fe5405, f564749b3b26), 1 hunk in net/core/dev.c.
bpf-next will only see those commits after 7.5-rc1. I can rebase after rc1, or
the conflict can be resolved at merge time (to resolve: take net-next's side
and replace the static dev_xdp_install signature after dev_xdp_prog_id with
the 2 line int dev_xdp_validate signature from this set).

I cannot simply retarget the set to net-next because it uses bpf_mprog_defer_sync
(32b66b94c86f) which is only in bpf-next, to avoid a synchronize_rcu() under rtnl
on every chain change. Dropping it would mean either that synchronize_rcu or
open coding the same deferral in xdp.

Cheers,
  Nik

