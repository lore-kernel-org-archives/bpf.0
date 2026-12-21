Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.208.47
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797859219;
	b=e4QbFvLUUaCqtQBSd/3oGl3mTF8K0EXi8XwGCto8GDBU4Xh3E/h+2kplNYYXS6NcRz6i
	 bH8mmEPL3rMh2LmAqNw5RrtlXoGuxGmqviPeUENw3nuQwdg5Qkr/dKCZlit7dZJNgjQy0
	 qepCs51bv7DNhqFC0vOQQM5aPPp5xvRigJdJF69CRx/Lv6J+T6bY/cMhtzpC+T8XhDa0Q
	 aaJFMMH90eWDibqtwLj6UiJaqptppVtgt2n0PVWojhugSkwx4FxD4twCEvWB+I7ROA/Da
	 mFT2bv3edJjkdEcNpl74XdV16t0dcCgm1tJZSWZGyIEAk2FCCzMPkbOM9LNGJafj5lg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797859219;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:In-Reply-To:References:User-Agent:Date:Message-ID:
	 MIME-Version:Content-Type;
	bh=Slo9dZnQn3EQnHjDCuzDllAOWhMloTNlNsluL0C0oUk=;
	b=hIEhDUoJJfLWGKqieftK/FcIw55zXo67uAvulhLV3sP9efiNSceo7ODoJbei22/VD7dp
	 wyqqGF7ZlR6dPOsNf1o8QfbV2ZlPkinclHcxTaFlHd6b2aTlONwgBldLOPJRYOPcLH39m
	 Enu0GBaNmWcJM427CWAr58i2gz6srs1lZWkUdj88eBrLqQt/zgoRQEfKUhjpHQF3LxTEs
	 hMPWyA12OWB+WRJNJb6Z8Qm9iiJnLPsO8BKCIw9bbjVOkhGQykrM3YgKVGq8UhNVh/OQk
	 esxy/6PJoD2yp9L2f2qPmGaxc1I90KNnnISnUeEwzsO1PJacZ8D9sYr/3Bz8zp+x7zg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=cloudflare.com;
	spf=pass smtp.mailfrom=cloudflare.com;
	dkim=pass header.d=cloudflare.com header.i=@cloudflare.com header.a=rsa-sha256 header.s=google09082023 header.b=RFE40QQX;
	arc=none smtp.remote-ip=209.85.208.47
Received: from mail-ed1-f47.google.com (mail-ed1-f47.google.com [209.85.208.47])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id AC500606A680
	for <bpf@vger.kernel.org>; Mon, 21 Dec 2026 13:20:18 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org AC500606A680
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=cloudflare.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=cloudflare.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=cloudflare.com header.i=@cloudflare.com header.a=rsa-sha256 header.s=google09082023 header.b=RFE40QQX
Received: by mail-ed1-f47.google.com with SMTP id 4fb4d7f45d1cf-6c94d1ef71fso4024953a12.2
        for <bpf@vger.kernel.org>; Mon, 21 Dec 2026 05:20:18 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=cloudflare.com; s=google09082023; t=1797859217; x=1798464017; darn=vger.kernel.org;
        h=content-type:mime-version:message-id:date:user-agent:references
         :in-reply-to:subject:cc:to:from:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=Slo9dZnQn3EQnHjDCuzDllAOWhMloTNlNsluL0C0oUk=;
        b=RFE40QQX5JSH1BB+YYXQCptRckIOIedzFy73jk9hL8Yc2bEy/sGly0NyIwTckAUHaB
         oewfuMbEev0E1HgCWAgMEozfMXDuEIo2Svu4K7EyyPLgFIJy3LWl45zDDdaWUknPRm47
         kbS+miZNaX6Bl85JDLpfisAYXmmQUuQeVsuw+1utj7TayinXhcF/jNnNu53oe/9bjXU1
         AlZepNq2R6Xps6RjMjrPTOtS3RkmnFDRjp1TrJ/KXsju1hg5WcqCNc+CwH8be98zlVjg
         4m3UHyoc9ileVTz+uHAxldHChUybunUTtghYhn26rsHUunqpmAjPJFdTXxKcmKToQKWH
         rD6g==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797859217; x=1798464017;
        h=content-type:mime-version:message-id:date:user-agent:references
         :in-reply-to:subject:cc:to:from:x-gm-gg:x-gm-message-state:from:to
         :cc:subject:date:message-id:reply-to:content-type;
        bh=Slo9dZnQn3EQnHjDCuzDllAOWhMloTNlNsluL0C0oUk=;
        b=ys1DPtiVLrz2oHk8pPwoz4czk02vwNbbk+ZoBjd5auP0iFU/ev4viUNaQRGCmLa2Cd
         zPTQWW4q0llv1wjIP5Jwx3ZsZGosbq3O3Bh+tdWuyBEdtfXDZMVrWfm7wTQvJYSy8Hgw
         AFu7p9QKetJZWWOI+JBrtjtrt7O0U4Xpljot9CFOsU30+lLAy0YgKfeUC5bShOZP+1te
         4ItFMGKsX8p2Ikkqm/OGHJaHBWK1noZM4wE0j9ERDnWNf2MDr8LdW2TO7GNl+dXVRJMX
         /zVTRat4Jn1a3RpkWtaOsSFUKKgxTqvYzJp7c2X7BLQv9nfhmSNGmskkARhhTbPRIZhV
         SnuA==
X-Forwarded-Encrypted: i=1; AL+hErHVZ4wJrPLsGfie73ltRDcTZVYsbNpDPfC8ks3lCfMFda4vom76EH6CbtzsaotDwmgDiZo=@vger.kernel.org
X-Gm-Message-State: AB4q+uEYiQTXf/POrldPKqHtzjamJORBc8xZR0YBTJODrzfO6zV/I3+p
	YYedF1BFs3WRT6gK0gG6rHreosYiDKWwW4wyarxrmJIt9688Z1/QUqk3CRRCMQBf7Pw=
X-Gm-Gg: AZFdTZcl6fiKYOehNr37y8keLs5f1TZAPZgJzNra1QFN+ElsIt1EPpnT1I+EhoDd9zl
	nH5R2lNoNNOucFgAB43Eqzsx8isaGfMVuJgB2HmD9GBvgsz7HSCMaOA71rLxjVMCCg6BZGglV2K
	1FuDVRdjkdQu2uQTHTPmg0xxebAuVnby94gIdCBjF5X630Dg2T96+VI/R49c8vqKg8NxHBoE+TU
	V3dUZprHhivgFa0pHhWKURkuE4JUezovsREMBRxGFshRZTsZNssjqVn+M4ZRduXqseYfkJvRQaZ
	LpflVNQbpoUPcdWM01OvAeT/yzTPKd1ny8kvIVS20fx8QATMl6q5/CkbqK4JfRNEBaFN+omXfk0
	LaFub+SIoU/roMVnRpxk2hJTa69G9fZ1xWcAkOGfTMA1xdLtlvMjlYIkqGyUUC6Gn5UTB0kbGM3
	FG4rBs95hIg9ZRgBOL/aadbObdi8ttgAsp2zVIgwRi+k6k/a77M2UuPeI8ih8l6qFU+48tdSOBx
	Wpkik4B6AURNTQDVv49clZeKbaMWyGZQtPq/u8VigZ5Zr5s2tVdg8BTZbH7Z0zOg7gmGbIQQ5QP
	I4b3ypxXFrnXZ/3nKWs/kNIghr6eC2Q892dxu5AzSRdDkS2kNwimhdtxnHjrUO1T
X-Received: by 2002:a05:6402:50ce:b0:6bd:b1f:2ed6 with SMTP id 4fb4d7f45d1cf-6ce613e5399mr3833502a12.2.1797859216984;
        Mon, 21 Dec 2026 05:20:16 -0800 (PST)
Received: from cloudflare.com ([2a09:bac6:5067:2969::420:71])
        by smtp.gmail.com with ESMTPSA id 4fb4d7f45d1cf-6cfb284ede9sm1141054a12.6.2026.12.21.05.20.14
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 21 Dec 2026 05:20:15 -0800 (PST)
From: Jakub Sitnicki <jakub@cloudflare.com>
To: Joonwon Kang <joonwonkang@google.com>
Cc: 163wangjack@gmail.com,  andrii@kernel.org,  ast@kernel.org,
  bpf@vger.kernel.org,  daniel@iogearbox.net,  davem@davemloft.net,
  eddyz87@gmail.com,  edumazet@google.com,  emil@etsalapatis.com,
  fw@strlen.de,  hawk@kernel.org,  horms@kernel.org,
  john.fastabend@gmail.com,  jolsa@kernel.org,  kernel-team@cloudflare.com,
  kuba@kernel.org,  kuniyu@google.com,  martin.lau@linux.dev,
  memxor@gmail.com,  netdev@vger.kernel.org,  pabeni@redhat.com,
  sdf@fomichev.me,  song@kernel.org,  willemdebruijn.kernel@gmail.com,
  yonghong.song@linux.dev
Subject: Re: [PATCH net-next v2 01/14] bpf: Introduce per-packet metadata
 storage for BPF programs
In-Reply-To: <20261218221040.94340-1-joonwonkang@google.com> (Joonwon Kang's
	message of "Fri, 18 Dec 2026 22:10:40 +0000")
References: <20260910-bpf-meta-inside-skb-ext-v2-1-0b21e42180b0@cloudflare.com>
	<20261218221040.94340-1-joonwonkang@google.com>
User-Agent: mu4e 1.14.1; emacs 30.2
Date: Mon, 21 Dec 2026 14:20:13 +0100
Message-ID: <87y09iu5wy.fsf@cloudflare.com>
X-Mailing-List: bpf@vger.kernel.org
List-Id: <bpf.vger.kernel.org>
List-Post: <mailto:bpf@vger.kernel.org>
List-Help: <mailto:bpf+help@vger.kernel.org>
List-Subscribe: <mailto:bpf+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:bpf+unsubscribe@vger.kernel.org>
List-Owner: <mailto:bpf+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain

On Fri, Dec 18, 2026 at 10:10 PM GMT, Joonwon Kang wrote:
> Hi Jakub, thank you for this patch that I also need for my work.
>
>> @@ -11824,7 +11831,8 @@ static bool is_kfunc_bpf_preempt_enable(struct bpf_call_arg_meta *meta)
>>  
>>  bool bpf_is_kfunc_pkt_changing(struct bpf_call_arg_meta *meta)
>>  {
>> -	return meta->func_id == special_kfunc_list[KF_bpf_xdp_pull_data];
>> +	return meta->func_id == special_kfunc_list[KF_bpf_xdp_pull_data] ||
>> +	       meta->func_id == special_kfunc_list[KF_bpf_dynptr_from_skb_ext];
>>  }
>
> This check may invalidate the packet pointers more conservatively than needed.
> For example, when a BPF program gets a packet pointer and then calls
> bpf_dynptr_from_skb_ext() without BPF_SKB_EXT_F_CREATE, the verifier will
> invalidate the packet pointer anyway although that call is actually not meant
> to change the packet at all as the slice returned is read-only. So, can we mark
> it as packet changing only if the call comes with the flag or the flag is not
> found?

Thanks for feedback, Joonwon.
Agree we shouldn't have this side effect.
It's on my radar. Poped up during a local Sashiko run (included below).
I might have stop piggybacking on DYNPTR_TYPE_SKB_META...
Will repost the series after the holiday break.

--8<--

> @@ -705,6 +705,7 @@ static enum bpf_type_flag get_dynptr_type_flag(enum bpf_dynptr_type type)
>       case BPF_DYNPTR_TYPE_XDP:
>               return DYNPTR_TYPE_XDP;
>       case BPF_DYNPTR_TYPE_SKB_META:
> +     case BPF_DYNPTR_TYPE_SKB_EXT:
>               return DYNPTR_TYPE_SKB_META;
>       case BPF_DYNPTR_TYPE_FILE:
>               return DYNPTR_TYPE_FILE;

[Severity: Medium]
Does mapping SKB_EXT to SKB_META here make writable extension slices
trigger unnecessary packet-head copy-on-write?

For a SCHED_CLS program, bpf_dynptr_slice_rdwr() calls
may_access_direct_pkt_data(BPF_WRITE), setting seen_direct_write.
bpf_convert_ctx_accesses() then emits bpf_unclone_prologue(), which calls
bpf_skb_pull_data(skb, 0) on cloned packets. That can reach
pskb_expand_head() and copy the whole linear head, adding allocation and
copying cost plus an allocation-failure drop path. The independent
extension block already has its own copy-on-write through skb_ext_add(),
so none of this is needed for a metadata-only write.
