Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.43
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797700627;
	b=NeV31ddlx8UsIITlnLqv1oxgze7yfl7Nak5j4B3B8UPNCu6mpBjWvm/l0XQNPcJVsl0T
	 qmqrOxC0e15uxVyo/qqji/ba0hvwHJcYyGx1pinrgHk5EFNqNwJtBr051cFkkErGbhW9s
	 kAXDwuoebFYuJ4D9Hcw2iXcE4KGBiWu2BStq1vEcwT8wBiUqI848Ten+5NmNNmrURkanB
	 TOqK6YW4tjYL8AsxtvCxPO3iy+6akCxSeHb+UbR+QJ1y4IKRboCvK4kBBpL1sgsas8Yu3
	 6lXAWlHKhSxZP5fEW2Mbzr9iovg1qsj7y/Y4SuDQrvZH8daAwbiSwPqgbzGjcX9waFQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797700627;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Message-ID:Date:MIME-Version:User-Agent:Subject:Content-Language:To:
	 Cc:References:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding;
	bh=/OaXKR3SfntlPy9qq150FLsGKUBQK0lJVCAQ0K5eb3A=;
	b=ALq/xAUu/8RuzGlqCAKrUZdtPlow+icSuonFVHlf885A2HC+0K6up2YoTNz3x8UtV2HY
	 eDSlg9cDWbeUGIAGMIe+wF3ozbPGzu43V15bZJOMhK3TGfePwO5rghRLNyDyQsj5D910l
	 3fX7lsrvOHYk8llf00EQKXOJ4/HPVoaXLFtv7IiKSoKDO9mD+EkozVPHSOlFf7tPorYUD
	 WX3tOGf9BhY4Wqx1oU8RM6OViOg/PlPL0CqtS6ioItkhDGrLfy0U+zxfqO38CYHqQBkMQ
	 fis9UUgJoU5afN9P/ky5NCTtF1DEvFHmpXfn6irKz+0q3GVs6R0fVyVnh+tQxc/gDOg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=blackwall.org;
	spf=none smtp.mailfrom=blackwall.org;
	dkim=pass header.d=blackwall.org header.i=@blackwall.org header.a=rsa-sha256 header.s=google header.b=cktPVLO1;
	arc=none smtp.remote-ip=209.85.128.43
Received: from mail-wm1-f43.google.com (mail-wm1-f43.google.com [209.85.128.43])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 82138606A332
	for <bpf@vger.kernel.org>; Sat, 19 Dec 2026 17:17:07 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 82138606A332
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=blackwall.org
Authentication-Results: smtp.subspace.kernel.org; spf=none smtp.mailfrom=blackwall.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=blackwall.org header.i=@blackwall.org header.a=rsa-sha256 header.s=google header.b=cktPVLO1
Received: by mail-wm1-f43.google.com with SMTP id 5b1f17b1804b1-4bd81927addso23449995e9.2
        for <bpf@vger.kernel.org>; Sat, 19 Dec 2026 09:17:07 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=blackwall.org; s=google; t=1797700626; x=1798305426; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from:references
         :cc:to:content-language:subject:user-agent:mime-version:date
         :message-id:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=/OaXKR3SfntlPy9qq150FLsGKUBQK0lJVCAQ0K5eb3A=;
        b=cktPVLO1et4FgbS59HRpcdHSkkeMbDFW9X7JGWgBjFkK+Fl0zUHwK2QVmE1+NupXOT
         EIZT8ThKmvygwdHyRSBmdmwu33ZD7A21j20fS4sbi/gtL0AJZr+K+GvNdnaC+pcdItRp
         QiS5lSyM746U/gBcz6b4E/coI+RHnj63nCXP1X397jvbIxKBl6yu0RYnESJ/MeNEiSF2
         Xq23u90Y2qbfEzQNHDTzhx+h1HJBiD5togrGSR7yGxsL9NHt6TgW7GYCig7Pu+cZnoLR
         UsgfQo7gZ4E5NrAI1+rKxBgXusjTFVO+T7J29Wqri3tJLpAaceAtknjtswaGCdHxcB8d
         77dA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797700626; x=1798305426;
        h=content-transfer-encoding:content-type:in-reply-to:from:references
         :cc:to:content-language:subject:user-agent:mime-version:date
         :message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=/OaXKR3SfntlPy9qq150FLsGKUBQK0lJVCAQ0K5eb3A=;
        b=alaaziNZHqWxP4y8JUn+k7n5Y2jMeXWVR40VM5GK822W9cbkxpopcbY3G9yznKCgkf
         JQzPk48nD2j0thr+V0Hi/3IjzBqgtMKsl419QnvqfL+8pysFkhJjbQJXnskuNdpM2Trc
         3b/7y1nmSCfmG6iNGDShwXVzO6w1jlx2ocK4O1WqsEkD8uSCgmKWAK1VAGJzPdOMLDb1
         HYtm6XCAAuEXpU1pVxrD/u+XLlmyc+hZTYYdggh0F+Qig4Z6v3GEuOULSCuOLsocezRH
         2gIj8pwEESWuI/aaQwIyg9mJlKdu6oi58lD0RuWQc0tjDN+OK3RGjLb4s5qE7947Gl+c
         zwDg==
X-Forwarded-Encrypted: i=1; AL+hErFkUjM7uL6JacFRKe9sqN0WQY7Gv3I4g9VwqE8ELS4RAD+icMRnU7QzBpC9L/3JLK58xLQ=@vger.kernel.org
X-Gm-Message-State: AB4q+uHGvvAcIkASEfZLRJk3E4zVRYiGYxCem/1jF+LiCBLJzodi1VBk
	p/Lj5IQpRcvWt2rG77r5pE6bD/eGtic527PYHBahRAiOEy34ui/WLg2220aL5Oa3Les=
X-Gm-Gg: AZFdTZe0w8/Qy6gaVWEU9H0zl5N2rV7jjLXnoEYkvVaGYG02zc1ixO///7OUDVHYIK1
	byErnWxk+ckY0pgYvanyi5BfEQv4RG8eIVZ+RXD1XdoOVZ6TSK8fLPSZjzFz5zqGSNRSUSOnpSb
	C6mIPIEUeyJVF0DG5bf57NdVPcZLB7V+GZ9QH6hhUulMPda67rVDY/5x2pFo46TBZHJaMNZMDyO
	YfdhWoufaz6WAkpfEShXLxP2Q/aRJmWRoh6EaHhowdlDBf4B87NHG3lUCvJTIatMcSwm7cvZJoH
	2Vhk/Djzf6ppjWau0IiV3tQMPfYb67uDzHrYuRDz1uhkCMr06k/7mSfO43NRD40OmePcS5bEI1R
	U7r3DDN3yLtqrbDZRbWfS0tbcCMdoalmDi8UxJmJhLNxSA1GnxHQjIbNXRIGM3QaveWoi6o9lBZ
	1ghczIrtdHmEF9+x4y9fP11mJ0kZHkCcJUMxOsB6wJSAtWW7+k+hecgasqec7KNfVQDu0rFnCDI
	EnQhtdI0bsS/RqF3Ojar1IlTKIqS4CMJZXEl9inp6LG0q9qnCDASql9RhhnAN6qpnMzH9WOZ0QD
	/R71f1YlLQz5x4I75wM2g52cLtB8RW45gt9oc5xNx+UWULg4ldcl7nlC0EDqajAzUGAooz8REZm
	/rGCk
X-Received: by 2002:a05:600c:840c:b0:4bc:21d1:6aed with SMTP id 5b1f17b1804b1-4bdb256a88fmr41599795e9.24.1797700625872;
        Sat, 19 Dec 2026 09:17:05 -0800 (PST)
Received: from [192.168.0.161] (78-154-14-127.ip.btc-net.bg. [78.154.14.127])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bda46c0163sm89415785e9.3.2026.12.19.09.17.04
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Sat, 19 Dec 2026 09:17:05 -0800 (PST)
Message-ID: <da074b84-c70d-4552-a716-a296746ef172@blackwall.org>
Date: Sat, 19 Dec 2026 19:17:04 +0200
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
Subject: Re: [PATCH bpf-next v3 00/12] bpf, xdp: multi-program XDP attachment
Content-Language: en-US, bg
To: Alexei Starovoitov <alexei.starovoitov@gmail.com>,
 =?UTF-8?Q?Toke_H=C3=B8iland-J=C3=B8rgensen?= <toke@kernel.org>,
 Daniel Borkmann <daniel@iogearbox.net>, bpf@vger.kernel.org
Cc: Jakub Kicinski <kuba@kernel.org>, Jesper Dangaard Brouer
 <hawk@kernel.org>, Stanislav Fomichev <sdf@fomichev.me>,
 Kumar Kartikeya Dwivedi <memxor@gmail.com>, Mykola Lysenko
 <mykolal@meta.com>, Willem de Bruijn <willemb@google.com>,
 Paolo Abeni <pabeni@redhat.com>, Simon Horman <horms@kernel.org>,
 netdev@vger.kernel.org
References: <20261217134102.1002987-1-razor@blackwall.org>
 <87h5gb948d.fsf@toke.dk> <d3d161f5-7c89-4fc7-a3ef-13cfae7777ef@blackwall.org>
 <773ff81d-5181-4c3b-8e2b-a0ef81d5b603@iogearbox.net>
 <DNOIW6HT4TB2.DWSK4D5EEFRG@gmail.com> <877bh5ckiu.fsf@toke.dk>
 <DNOVMBKY3OGU.3G5FE7701Y9L0@gmail.com>
From: Nikolay Aleksandrov <razor@blackwall.org>
In-Reply-To: <DNOVMBKY3OGU.3G5FE7701Y9L0@gmail.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 8bit

On 19/12/2026 19:13, Alexei Starovoitov wrote:
> On Sat, Dec 19, 2026 at 08:17 AM Toke Høiland-Jørgensen <toke@kernel.org> wrote:
>> Since both modes clearly have value in different deployments, how about
>> we just support both? An attach mode flag (BPF_F_CHAIN_ON_PASS?) can
>> select between them, and dispatcher code can chain or abort based on the
>> return code and the flag;
> 
> I like it. You meant something like:
> 
>    if (act == XDP_NEXT || (act == XDP_PASS && chain_on_pass))
>            continue;
>    return act;
> 
>> We can introduce the same flag for TCX attachments[0] to
>> make the API consistent and be able to reuse the same multiprog
>> dispatcher later on.
> 
> Let's not. tc progs had TC_ACT_UNSPEC long before tcx.
> No need to add uapi just for symmetry.
> 
>> This also has the added benefit that XDP programs attached via the
>> existing APIs (whether netlink or bpf_link) become just another program
>> in the chain, attached as if it set BPF_F_AFTER|BPF_F_CHAIN_ON_PASS, and
>> mprog-aware applications can attach before or after them however they
>> like.
> 
> I'd rather keep the legacy prog last and its verdict final.
> Those apps didn't opt in and have no way to ask for a position,
> so the order would depend on who attached first.
> 
> 
> Nik, Daniel,
> 
> does that work for you? If so, for v4 pls:
> 
> - add the flag in this series, so that no kernel has XDP mprog
>    without it.
> 
> - keep it in bpf_mprog_entry (u64 bitmap?), so it's swapped together
>    with the prog array. It cannot be in the prog, since the same prog
>    can be attached elsewhere with different flags. The fast path cannot
>    get it from the link either, since cp_items is memmove-d in place.
> 
> - report it in link_attach_flags and in bpftool. bpf_mprog_query()
>    always returns 0 there today. Admins need to see whose XDP_PASS
>    ends the chain.
> 
> Does it make sense?
> Also how would it fit future xdp_dispatcher-like optimization?
> 

Agreed and it does. I asked if I could do it in a follow-up, but I'll re-spin a v4
with the flag in that case, so Toke please don't mind my question in my previous
reply to you mail.

Thanks,
  Nik
