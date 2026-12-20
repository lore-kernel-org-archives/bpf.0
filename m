Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.41
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797776385;
	b=KLq9E1yKxB1J94WDGjUYu2bRaQaptOzxX+sgM93atABr/gvqsPz85cHI4Ip4uH91babs
	 9TODcQfaTPUiRgyKHQg7Uj11NkO+x9cv7OGcT2YE3XzqLX5goq0LCQzempzR1AJdDn2zy
	 HalMB9XpeZ+HI5vMsq2pYgGPHLqQREhkB2R0nzwuYMGw5YIalpjHXKelAqkTGFB5OeD/H
	 nqyYvtepi8mipdX9FUMqZDYRQdHSLdRqxOe9w/tvyXb67kliZI7HFGK+4WbfYArN4EEo/
	 03eEY1UphQr4Em4sf775SrcyazfF0b6lfn/V8of58SH0JgP5GmAk4iJcoqAUQP1xy1w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797776385;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Message-ID:Date:MIME-Version:User-Agent:Subject:Content-Language:To:
	 Cc:References:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding;
	bh=BQ5z1Zh2aOxiXQa+IIdxUgjkQRs24Hb7puuULdTK11E=;
	b=3H7PYcwINBlSazS+N3BbPs8XMXFaBigej6SoY4GeYSzk6JZGh0Phe08XwDLl96C3s1vO
	 zxODgmNTG5X/c+6rHAgH7vF9HBbyu+OlKRsz2YgwnukHlzeBf8pzVpWjDpuM2Ieo3FROC
	 Gt/dJrsNbrHe1jOMgumqH4SchOB1gIps7gh+v2p5G2a8ZvrCq0+Xh0L8DVexksOKy+/wt
	 U1gRm4ciOf13sVuwajAn4ljfDT2M4bwP381sz9kWndicO0Koc4P0rM4ua14HKAylNCRqM
	 2WI2dN3HT/8+hmChStYZLNQj+Ah7eUd4NgVcCsLtFtFbP9NW27UmZEC994/fQHgRZrw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=blackwall.org;
	spf=none smtp.mailfrom=blackwall.org;
	dkim=pass header.d=blackwall.org header.i=@blackwall.org header.a=rsa-sha256 header.s=google header.b=lgRhlHEt;
	arc=none smtp.remote-ip=209.85.128.41
Received: from mail-wm1-f41.google.com (mail-wm1-f41.google.com [209.85.128.41])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 89153606A325
	for <bpf@vger.kernel.org>; Sun, 20 Dec 2026 14:19:44 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 89153606A325
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=blackwall.org
Authentication-Results: smtp.subspace.kernel.org; spf=none smtp.mailfrom=blackwall.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=blackwall.org header.i=@blackwall.org header.a=rsa-sha256 header.s=google header.b=lgRhlHEt
Received: by mail-wm1-f41.google.com with SMTP id 5b1f17b1804b1-4ba013938d7so30288595e9.2
        for <bpf@vger.kernel.org>; Sun, 20 Dec 2026 06:19:44 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=blackwall.org; s=google; t=1797776383; x=1798381183; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from:references
         :cc:to:content-language:subject:user-agent:mime-version:date
         :message-id:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=BQ5z1Zh2aOxiXQa+IIdxUgjkQRs24Hb7puuULdTK11E=;
        b=lgRhlHEtl0h8T+1ozTbZB6Lcdf399fWfBL2PAxcA+uhzQV9Xm3Xye8BSXwVx94cCRk
         44WrsnhCZ0dq+cJdS+XRf2V1sEqwANMpvXReLlOMncXYZSjxAlc7HlMjI2KFIloY60IT
         4E26kQMv/sX2hNLwdlDk5rn3kqDa+yuPNW33xsKjSeTMx3p0IIyw2p+LvvzvpgGOSJbs
         INZCsHfNAuamb/tCiKZFWkjK21J5A2hlNJ/38kBHPgukc/0HMwShFuC8jMOUeoUPNqFD
         OGNLiksofNQT3f7v6BeoNQvpXQ7NUAibAmQvXEQ3UVrQf/+XjxC2FwZ0kzXl5Wqi8SRq
         NRyg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797776383; x=1798381183;
        h=content-transfer-encoding:content-type:in-reply-to:from:references
         :cc:to:content-language:subject:user-agent:mime-version:date
         :message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=BQ5z1Zh2aOxiXQa+IIdxUgjkQRs24Hb7puuULdTK11E=;
        b=rykVn3ijsmlCvqdqb9bu5Qpv1HbAxt47hQ/zDXGMak4K7KJoNRLv6n41h1iBWtAWmG
         ZG8PRpvtaWyKU3OK/vCC4BUxI/PAOm48bXG6yWG7dGXtWQgTnpYYCjyibE+oZ6AifN6a
         GKVMqgyG9fPpVRFdG9QoG03ZG9XxrNBJ4TRUXAVwQMzET8OP1bs5cr2ZQ5bxdGv2PC1s
         DgcEYGIFvnrpJnua9tLLkeOJR+qD/ueACX4NZ6kSRYB4uIxWwxA9Utmy0j8tCkms/ta7
         dYwjKiBsGbhAUEfCei3aISYAUjlM6yzz65QcrpRPhUg/D1zP98rFEez/t/uUGN2EAd3q
         sWSw==
X-Forwarded-Encrypted: i=1; AL+hErHdEXexaRlIqOeyzRXtdI3PpwkNO+uE4dNAVCkVYHe42MpMtzsi0HWgrXjN+FVpVA6X2KY=@vger.kernel.org
X-Gm-Message-State: AB4q+uGGJiOgoA0u28qLgnNiceIW+eRbd1cVH04OSEnGuslzNhBjyM7G
	eEmumbdbIS6OLAECJ5r4Oo+fDBdGQFFDtrr3MafglL8WwnrlkOWuQwo1yT5nUKjvsZs=
X-Gm-Gg: AZFdTZdGGTfDv4LUS7iLCi3qdLJz93EWRfGdJ72eECwnh2tvDhi7ukD4cTHVzC0fvE1
	4TtpWb+sFWCUpaEvAdaKvFfeKlNYWmqGeL7dRHPHJRCyjcfIILH1dHeW3mWOx4ShZdoQI7HFYne
	itqNz85eHAa34TGQNBcj4nAFOAoMscMbFlDZfGOJcsgeE3373LPzGCx5jLKR8XbJVO/Z60Bsry2
	G1ns2WF5MwaWb4NnRmVyCtYD+GatFA9p3Tm3mmChiIOR6oMYftMsSgHFQtElcGa6Hw32LyVAcXw
	5bIHfAbhdZUoBJylCc2MYfqAEH3naWBZPQaCp13jWZ9q2/XcsVQd5Iw3K60X1PnQtjM8ZmuJvHB
	TuRvjKJwOwSE6HSOGSk1+iIAVZs3nTAPdmsKpGruTZ6zTphqJolZdOpuwkWFQjAcRhhYlp538Iq
	t/CjqNaOwphrJjx1iJ7ecHYOWjX3W4PqzA079i2rmCywgqdqSMu0tTqqcrceGiFt8pge4k+Jzrq
	aQp2Tveytw2uox1R/NcaMMDjFAP+v5f4j3cx3TX65DxJzs3t/aiV5q6MsSGbI8O98cckv4S6AtS
	cj6bT/Pbqnshp3/uwjR+ZIZUZ0/LtmUi15hEmI4WU4R3OQ+1BVFfnK42g8m+Rugbr+LOIlyAFBF
	+he2q
X-Received: by 2002:a05:600c:6612:b0:4bb:7581:2bb9 with SMTP id 5b1f17b1804b1-4bdb28ca2fcmr71568485e9.22.1797776382273;
        Sun, 20 Dec 2026 06:19:42 -0800 (PST)
Received: from [192.168.0.161] (78-154-14-127.ip.btc-net.bg. [78.154.14.127])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bdb1056a43sm116559895e9.14.2026.12.20.06.19.40
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Sun, 20 Dec 2026 06:19:41 -0800 (PST)
Message-ID: <4ed5a4cb-e040-429f-b069-13a04133637a@blackwall.org>
Date: Sun, 20 Dec 2026 16:19:40 +0200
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
Subject: Re: [PATCH bpf-next 0/3] bpf: Fewer and shorter RCU waits for tcx and
 netkit
Content-Language: en-US, bg
To: valentin <valentin@devling.xyz>, Daniel Borkmann <daniel@iogearbox.net>,
 Alexei Starovoitov <ast@kernel.org>, bpf@vger.kernel.org
Cc: netdev@vger.kernel.org, Andrii Nakryiko <andrii@kernel.org>,
 Martin KaFai Lau <martin.lau@linux.dev>, Eduard Zingerman
 <eddyz87@gmail.com>, Kumar Kartikeya Dwivedi <memxor@gmail.com>,
 John Fastabend <john.fastabend@gmail.com>,
 Stanislav Fomichev <sdf@fomichev.me>, Song Liu <song@kernel.org>,
 Yonghong Song <yonghong.song@linux.dev>, Jiri Olsa <jolsa@kernel.org>,
 Emil Tsalapatis <emil@etsalapatis.com>,
 Ihor Solodrai <ihor.solodrai@linux.dev>,
 "David S . Miller" <davem@davemloft.net>, Eric Dumazet
 <edumazet@kernel.org>, Jakub Kicinski <kuba@kernel.org>,
 Paolo Abeni <pabeni@redhat.com>, Simon Horman <horms@kernel.org>,
 Andrew Lunn <andrew+netdev@lunn.ch>, Willem de Bruijn <willemb@google.com>,
 Jesper Dangaard Brouer <hawk@kernel.org>,
 Qi Wu <shijing.wuqi@linux.alibaba.com>
References: <20261213215709.286145-1-valentin@devling.xyz>
From: Nikolay Aleksandrov <razor@blackwall.org>
In-Reply-To: <20261213215709.286145-1-valentin@devling.xyz>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit

On 13/12/2026 23:57, valentin wrote:
> From: Valentin D'Emmanuele <valentin@devling.xyz>
> 
> Detaching a tcx or netkit program from a live device waits for a normal
> RCU grace period under RTNL, and so does removing a device that has such
> programs, once per device and direction. On an 8-vCPU KVM guest, closing
> 1,000 tcx links takes 6.2 s, and removing 1,000 TUN devices with a tcx
> link each takes 6.6 s. Alexei asked whether tcx_entry_sync() and
> netkit_entry_sync() should use synchronize_net() [1].
> 
> Patch 1 does that, and can be applied alone. Under RTNL the waits become
> expedited: the 1,000 detaches take 15 ms and the removal 0.21 s, for one
> IPI per wait to each CPU that is not idle.
> 
> Patches 2 and 3 drop the wait from the removal, where nothing needs it:
> unregister_netdevice_many() already waits for readers for all its
> devices at once. This saves one expedited grace period, and its IPIs,
> for each device and direction that has programs; the TUN removal takes
> 0.18 s.
> 
> On a kernel with KASAN, lockdep and PROVE_RCU, the tc_links, tc_opts,
> tc_netkit, tc_redirect, tc_change_tail, netns_cookie and dst_clear tests
> of test_progs pass with the series, and nothing is reported when TUNs
> with tcx programs are removed under traffic, netkit pairs with links are
> removed, or a tc filter request holds clsact across the removal.
> 
> I wrote and tested this series with the help of an AI coding
> assistant, and reviewed it myself.
> 
> [1] https://lore.kernel.org/all/DMV63QDBPR8M.OQPRTU7QTUUC@gmail.com/
> 
> Valentin D'Emmanuele (3):
>    bpf: Use synchronize_net() in tcx_entry_sync() and netkit_entry_sync()
>    netkit: Do not wait for a grace period in netkit_release_all()
>    bpf, tcx: Do not wait for a grace period in tcx_uninstall()
> 
>   drivers/net/netkit.c | 7 +++++--
>   include/net/tcx.h    | 2 +-
>   kernel/bpf/tcx.c     | 9 ++++++++-
>   3 files changed, 14 insertions(+), 4 deletions(-)
> 
> 
> base-commit: 54e3802a0d7f58b8f0c0a79a58d01814961da899

Somehow I missed these earlier, the patches look good to me.

For the set:
Reviewed-by: Nikolay Aleksandrov <razor@blackwall.org>

Thanks,
  Nik

