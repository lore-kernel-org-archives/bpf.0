Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.51
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797700676;
	b=DVRV1ySFBhFIXkyz7veThERLAHjBTINLwiMtpDX58nKYLQUsd286d43VHgbnWCXj+RuH
	 8X+7CBwgd/ZdN/nUNs4BlWOe/sP4wb3LRolYEXB/mEvwAW9NZwY3bI7GqRU3HWGz430cT
	 ZI92mBg2LXMR2Oj1Rovy+LQI4TBrZaJTENTH4RGzTydY2+5396k0JJowZtq5Mr8ML6MPp
	 Wk8mZd4+iiz3v4ngqhmy0//mhWdGAYJaHZBF762odYAmFJGiwsefk3j8eWkwGBgCzqX/g
	 BZyopTeCe4OgVGIBSer/0Z7ISl8SOsDOUidlEssBDW6NXxs4RGL6Bqbhv1a3I2wd5LQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797700676;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:Message-ID:Date:
	 MIME-Version:User-Agent:Subject:Content-Language:To:Cc:References:
	 From:In-Reply-To:Content-Type:Content-Transfer-Encoding;
	bh=uuOHUvGFnNzeTd1zTN8iZNLrmtfsYSZlWbG+0SISoUs=;
	b=Umbw8MzR2hwKlNsDgpMhAtr4Soa3Do9uxELdGiqXoMlCn4U2fycIo2gKgIycAkqzGQBl
	 Q+UIjnqOS7mRtUN32yn7zGijuDVL7tfTPhdzrySY8yRQg3mh28NDN2/ZS3LvuWbPcXPh7
	 CG5kNrORRtPH+hhmKU5KUAESWjEM9GlaulVRAX1yfnSvg0sk6ZW48zKKSF0mTshZWmvbV
	 uGs19WCLa8ReGlSFdQycY56IMh70jKbg9Q1810tT/3TIwi757xYMa6fIyfiK/3ApMpCwY
	 wRhZtkRSogzgmo4bxoTFioqQf55yG6XeE/nhr1EG8GrMJKc6Rh4U4BbkPClWhnHt97w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=blackwall.org;
	spf=none smtp.mailfrom=blackwall.org;
	dkim=pass header.d=blackwall.org header.i=@blackwall.org header.a=rsa-sha256 header.s=google header.b=Jwu+BYGC;
	arc=none smtp.remote-ip=209.85.128.51
Received: from mail-wm1-f51.google.com (mail-wm1-f51.google.com [209.85.128.51])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 134CF606A32F
	for <bpf@vger.kernel.org>; Sat, 19 Dec 2026 17:17:56 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 134CF606A32F
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=blackwall.org
Authentication-Results: smtp.subspace.kernel.org; spf=none smtp.mailfrom=blackwall.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=blackwall.org header.i=@blackwall.org header.a=rsa-sha256 header.s=google header.b=Jwu+BYGC
Received: by mail-wm1-f51.google.com with SMTP id 5b1f17b1804b1-4bd882d75dcso13790945e9.0
        for <bpf@vger.kernel.org>; Sat, 19 Dec 2026 09:17:55 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=blackwall.org; s=google; t=1797700674; x=1798305474; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from:references
         :cc:to:content-language:subject:user-agent:mime-version:date
         :message-id:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=uuOHUvGFnNzeTd1zTN8iZNLrmtfsYSZlWbG+0SISoUs=;
        b=Jwu+BYGC56zYIZShvVgW8Q4VfaUDJDyVLCUtrCT/OOMXCgx2AoZnFRv6v2GWn2pyDQ
         al6NrJyBedmRSz/mw3f1mxKgei+FbRuFA7t1Btpvzn/y1OvswmDxtR+GeVc63cw/nsUf
         Gs+lUEl2sE0iWhnKHM0H+wm1j8wZfzO6Xuc8FJ0PxR0gYoh3kccfFuHKh3IuxBEEERXC
         ioFJUptLu3Tk9qVCyPHn5WXAwKI9gdKSoNqbu4JY9Y6sVgr0qgGV6i/ueEEMaHoqI1zV
         QC4FPlIGaQsPDJpbZcBXrU7qyxFPohpsRXd9rFQZ2HsZ3X/a3puNFGU3fJ2Rxnwk8m6O
         Jbvw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797700674; x=1798305474;
        h=content-transfer-encoding:content-type:in-reply-to:from:references
         :cc:to:content-language:subject:user-agent:mime-version:date
         :message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=uuOHUvGFnNzeTd1zTN8iZNLrmtfsYSZlWbG+0SISoUs=;
        b=Lluh3j+mqdeHxYBu7Lejr92pJsz45Skf/1GzE+S4GZyhDaonLhc6znnW6psknvCLsK
         GaUZDRL9MTG4Uz3sPEXsQ15kt1ZXhQQx2gEqoTy8pSfmQq82e1W4JsiqBk/qELnSz/VU
         higny2kr6tbzIDLm34b1MFD3WQxU8Fn62zxZtCVaYKqP6nN8sOvJSiE6kCL0jwKweXy4
         9UhlJT6AdA49JYrfb0gyGmCl78JqVgrKHyffDa//et2xBrLvMaPnXeplNJtzOZAFik6E
         2AcvyJ/S5a063Fli7qx8cc+ntpysGCztlw2nCa0crZ+KQOzqV12Lnqnz0iYH1TkHIkyY
         HTvA==
X-Gm-Message-State: AB4q+uH5PJWi7bca8gdsld10F18rT/JmfL8mLj2FsLNsrelnE+dciO5I
	nZMz/GiuFNdx15swOaSQM1NAmLomJKc2NHLAoKD9hJkxWFSHhA6KMRD8b5COD0avm64=
X-Gm-Gg: AZFdTZfhncJC9xnjGOmbVnwvluvOVw4sLvWcAtejMUk4k7uIg21XpOm87+72yZ1IUyK
	m9f4C5gkJicTyBKrgA/EoXDFjt3XM+tecJYMgjj9TKydPjwtC3oAfvDVORS5PJKK10Q37B//+71
	lxWKI4mAh0ccdnoDJYPiicK74RZEUKT48zYWUbLCj+Gb8oS4d/CcQdzXr19rzWRlo5cvur+YN7X
	l5xbSQSR1OgHnjaE+0sNxyfVCSZtln+TE+E8dhIJE7rZgHtmVJUJFnXTcwWll+xQ7C5NJn+GSHW
	toG7sYrEG4rn2DjdjMmGMMJ+D0MvWZsY1qQUAEnhKhWnJ6/oqW0ljyQD8vomgr8EWd0ChuUsBeq
	eOworZtIsMvrBCRH+vVYB5RAAuwnsA6gQ9DsQKF94yqXogNfC/DbTY17x9kbsuZhQMCjTE3afzq
	tqG+E+YEUrnnM0cahXE7C3Z4s2AEEuhfEehhVOeW9qIfT+ZcDpIXuEbBujBW6moVYTAzveYzK50
	0J+xMxsCS3UPHSQqAuNFsRShFqsxnSPyjyC4fkWC8ZqwzKwHoerLTSSU7ghyK/gGNlAbPdxK5es
	oa8VtlhwDGekDvf+d+RvIMQelCVQn1YGp5bCi/3oyrrivJveFT6oQOZX263uXbr9UvedpkK+2Si
	PQ1Sf
X-Received: by 2002:a05:600c:8b64:b0:4bd:991f:a67d with SMTP id 5b1f17b1804b1-4bdb25760b0mr37759465e9.7.1797700674638;
        Sat, 19 Dec 2026 09:17:54 -0800 (PST)
Received: from [192.168.0.161] (78-154-14-127.ip.btc-net.bg. [78.154.14.127])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bdb5f32ab1sm30533865e9.3.2026.12.19.09.17.53
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Sat, 19 Dec 2026 09:17:54 -0800 (PST)
Message-ID: <4520d03d-1fe9-4b58-a222-8a49d7107e99@blackwall.org>
Date: Sat, 19 Dec 2026 19:17:53 +0200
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
To: Jakub Kicinski <kuba@kernel.org>
Cc: bpf@vger.kernel.org, Alexei Starovoitov <ast@kernel.org>,
 Daniel Borkmann <daniel@iogearbox.net>,
 Jesper Dangaard Brouer <hawk@kernel.org>,
 Stanislav Fomichev <sdf@fomichev.me>,
 Kumar Kartikeya Dwivedi <memxor@gmail.com>, Mykola Lysenko
 <mykolal@meta.com>, Willem de Bruijn <willemb@google.com>,
 Paolo Abeni <pabeni@redhat.com>, Simon Horman <horms@kernel.org>,
 netdev@vger.kernel.org
References: <20261217134102.1002987-1-razor@blackwall.org>
 <20261219085722.5769a73d@kernel.org>
From: Nikolay Aleksandrov <razor@blackwall.org>
In-Reply-To: <20261219085722.5769a73d@kernel.org>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit

On 19/12/2026 18:57, Jakub Kicinski wrote:
> On Thu, 17 Dec 2026 15:40:50 +0200 Nikolay Aleksandrov wrote:
>> As Alexei pointed out, the series also needs acks from netdev.
>> I'd greatly appreciate it if someone could find the time to review it.
> 
> Yes, we'll get to it during the merge window, sorry for the delays.
> 
> Before I read the whole slop, could you explain why you care?
> I'm not super plugged in, but the noise I hear seems to indicate
> that the mprog stuff doesn't actually solve any problems.
> 
> And we already have a pile of LLM-found technical debt around
> XDP attachment and propagation, so this doesn't excite me at all.
> 
> "We have this in TCX and netkit" carries 0 weight for me.

tl;dr With shirudo[1][2] we plan to ship multiple independent XDP programs, and we need
       proper kernel-enforced ordering and consistent behaviour without relying on a
       custom user-space arbiter.

Today two independent XDP users can't safely share a device - with netlink the
last writer silently replaces the other, with a BPF_XDP link the first one locks
everybody out. The libxdp dispatcher works around it by convention only, one netlink
attach from a tool that doesn't use libxdp replaces it and everything behind it.

The kernel can give and enforce what userspace can't - no silent replacement, automatic
detach when the owner goes away, ordered insertion that fails if the chain changed meanwhile
and one place to query what runs. Who goes first is still up to the operator but nobody
gets replaced by accident.

Note that the series doesn't touch drivers or propagation. They see one ordinary program.
The only interaction I know of is with xdp_from_upper, which I'll handle in a follow-up.

tcx and netkit came up only for consistency between the three hooks, not as the reason
for the series.

Cheers,
  Nik

[1] https://lpc.events/event/20/contributions/2437/
[2] https://github.com/shirudo-dev/shirudo

