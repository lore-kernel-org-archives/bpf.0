Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.47
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798559410;
	b=WXBCmu88+zT9EpPQloX+4dq4Tzj+sIyQf603iMcFv8ulVDzN2geqCgB2QHkB0g+0LZS6
	 9PWNNsPb/JxPg12hb5CzjwppyNldsWCWO8HHE5zr2KVgTTFlEj1hrdndl73gWws5HJHwX
	 L/03ngKGyydtePoBsL9Ai+og7zx2MRbl2kigLPlGyiPdJfNLYkzIO7WXV1PonG4KKcHGk
	 y3Gxdyc7ys63uMp4nYS16RWZQFwUnqjM6LH2xec3HwOok40Y0W0Jx0kg4K6GUZdrSr2k1
	 NZ8vzLhWTULSN1ai9SoYpRPa3ZFAS5FnVQJTu6OkAvpNriF7YAGNol8B39e+WmNOl2g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798559410;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Message-ID:Date:MIME-Version:User-Agent:Subject:From:To:Cc:References:
	 Content-Language:In-Reply-To:Content-Type:Content-Transfer-Encoding;
	bh=6451tDhY+0vY4tbYCgQwMeQeC/pZvEz/9E70ShxebUg=;
	b=bS07678FEvCgmdoo8h0QFvVgt8yIqLcjW65E8GgH/VsgYJWSmtpukXUypfxuqgywRyvq
	 qn+YMyknLzYqQ73AM4zxX0gpIgnDQ5NOVxxucs1JGhysbVHGZHj2RZqdud6uQ8Y71sDMm
	 dLP3Co8nX2Rlb/ctRFqbFsVF4JmWqAdN2Cs2tc7/IQYqGCtBwMOrIipYGerklSWt9Ub0L
	 sOiUZQmCMDqvVTLCezFXdAjKmHNFznksJ5XAVTFFEZiSYjbqA2AP88BHFgHcOXOUXP3yu
	 1FJ5DOwCurbbnmkcUmuAmBGvHjxJjnaYDt9h/9GgN3nHvI91ue8lJqCY54V9YHYiCkw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=blackwall.org;
	spf=none smtp.mailfrom=blackwall.org;
	dkim=pass header.d=blackwall.org header.i=@blackwall.org header.a=rsa-sha256 header.s=google header.b=K5Ol5kZZ;
	arc=none smtp.remote-ip=209.85.221.47
Received: from mail-wr1-f47.google.com (mail-wr1-f47.google.com [209.85.221.47])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E0F87606A685
	for <bpf@vger.kernel.org>; Tue, 29 Dec 2026 15:50:09 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org E0F87606A685
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=blackwall.org
Authentication-Results: smtp.subspace.kernel.org; spf=none smtp.mailfrom=blackwall.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=blackwall.org header.i=@blackwall.org header.a=rsa-sha256 header.s=google header.b=K5Ol5kZZ
Received: by mail-wr1-f47.google.com with SMTP id ffacd0b85a97d-4eff4679153so5420901f8f.2
        for <bpf@vger.kernel.org>; Tue, 29 Dec 2026 07:50:09 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=blackwall.org; s=google; t=1798559408; x=1799164208; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:content-language
         :references:cc:to:from:subject:user-agent:mime-version:date
         :message-id:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=6451tDhY+0vY4tbYCgQwMeQeC/pZvEz/9E70ShxebUg=;
        b=K5Ol5kZZViqoCiWsd8J6iAXcGeEYGu4XFtJfGhxhvkf1QGim76SY/X05/KpqbhSasY
         RLYDn9DVGsJf8VUcC+8iMNWP5Ru+QTn/kj+XVxzHylJq0gPS3vcOiHalj49v+v9GJvZX
         RZUJNjKQVl5xSGAlFriXUcKj6DdaTpUAF/ZforCHYMKRZJjnQ47gvIUnmDB2bAZyMDN8
         ML7oAkqKfuLeXw6/rkjknEF3sTUSaa7tuPF9/8gZ1lNR5KGx0By2+8nFKjGVuKMa78tX
         KZl590nApilrkIO1kAt7bnY6bw0SPaVm2OK7TIXxjGEXzngout2Svx7jLU/ftOo2JZnZ
         CkQA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798559408; x=1799164208;
        h=content-transfer-encoding:content-type:in-reply-to:content-language
         :references:cc:to:from:subject:user-agent:mime-version:date
         :message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=6451tDhY+0vY4tbYCgQwMeQeC/pZvEz/9E70ShxebUg=;
        b=OqVdvnSTkCe8l8lCSIICRRS6zUEURAl/lQu33QE6hKWWp4s2istqM98scpFwX9W91f
         ARWcwnKWVSMJezs0v/Dyk9o9olOOtBE/zQY+KNyhVAfD7CbOXnSPbIEC5EihcqA/ehXB
         H8cp6d1NZFFK5crxN7bRXgha5MabUHRloGBydjTGDPzqIA4AoXIRz5TRpLtAD1xCN3iQ
         VBctOgQqm6ksJQ6sctAOxr2CuAB6fAM5Fkb4niaqrbpVp7fAxn8qlcHBrbbIEoRJ1tIj
         3F2fVOcmIcKWIb24tWkBWIu+lwkikBDCt17jeHcZxNRrOhlLixhHga9OB8FjlUKk58Ax
         sAfA==
X-Forwarded-Encrypted: i=1; AL+hErEeYitZUiasFJz5xfnhUl9oDMwuTeDLGOvyGsPs69A0DODaQ3Cp5GCxZkG3Nibw3PGdS/s=@vger.kernel.org
X-Gm-Message-State: AB4q+uHPSApb8H6DEmiZIkEDBuE34OeWgP7Ky/slAvcgx++1seXW15qf
	DrGMDnSqC+EhynzxusGSY4wSKHoYL1b8GehpLktbGZybtJp29N/UaJS0FDLmwVVvvN8=
X-Gm-Gg: AZFdTZcwOSjfXYNKD2QKDZyVHnjjvWAPwtehd16OP/kW0Vmxw++PRtoMxL+gDuPJp29
	VPNYW2dEbsIoH+Qb5ZGokzS7hPRNzKTdK4YsOiLJ5KWgiyifZF9S7JQ6ZgkxAOdPd6wK5opyK1s
	t55Rv3x9W+1ncx1NXytOgaMoTJLMKg32EnXRG4p4JoLCp44dZH85B0bYYUUmjOpwPii56/lErun
	XugQZ4JKNnKAyre+iuJwWI7FENx3HR8SUNEsfMYc+GIGv+AuItG7FpsL3Su2rMMF6tH1wglmqbE
	cTBIrq50NyJXVi8QxzAVaF8knI83f29QAq1Ymv9fJAPSdvDotDHmll5kZRLPr1hoviOh0Hmw8ur
	5+E2Vgssubbjii16D38wrUZggJ4IoIIx5ShEKgigU3vZuesP/ErzjBDoKCQWhWGMIRUvGgaciS4
	JCVZLA3Zm+p36879IRtSdvrKhXajrKGliND5zx5NX/SqzOpjj5upXJ/Rl01lnb+eiWjiv/Sc87Y
	6SIggpDllU7DyZstXLB1nl7adIWTykOz+D32CBNSwNPzdUog5GfyLjTnNmxGzd59FJOz0pjuJ+l
	cU8USSXA7hxDAlUmlCdVzxAEHp90ZfPr1hRNmFM6n5t7Xi1EvlXwlYtU
X-Received: by 2002:adf:e70b:0:b0:4ef:dfb5:d64a with SMTP id ffacd0b85a97d-4f00def0886mr29798371f8f.43.1798559408244;
        Tue, 29 Dec 2026 07:50:08 -0800 (PST)
Received: from [192.168.0.102] ([109.160.72.185])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4eee238c2f9sm66708490f8f.57.2026.12.29.07.50.06
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Tue, 29 Dec 2026 07:50:07 -0800 (PST)
Message-ID: <6019f86c-0e05-4bb9-9e02-0c8b41e5e933@blackwall.org>
Date: Tue, 29 Dec 2026 17:50:06 +0200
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
Subject: Re: [PATCH net v2] net/sched: act_mirred: add an Ethernet header for
 Ethernet devices
From: Nikolay Aleksandrov <razor@blackwall.org>
To: Minjun Choi <sbfmt06@gmail.com>, Jamal Hadi Salim <jhs@mojatatu.com>,
 Jiri Pirko <jiri@resnulli.us>
Cc: Ido Schimmel <idosch@nvidia.com>, Jay Vosburgh <jv@jvosburgh.net>,
 Hangbin Liu <hangbin.liu@linux.dev>,
 Shmulik Ladkani <shmulik.ladkani@gmail.com>,
 "David S . Miller" <davem@davemloft.net>, Eric Dumazet
 <edumazet@kernel.org>, Jakub Kicinski <kuba@kernel.org>,
 Paolo Abeni <pabeni@redhat.com>, Willem de Bruijn <willemb@google.com>,
 Simon Horman <horms@kernel.org>, netdev@vger.kernel.org,
 bridge@lists.linux.dev, bpf@vger.kernel.org, stable@vger.kernel.org
References: <20261229140106.657-1-sbfmt06@gmail.com>
 <36ff76fb-69af-436c-b0a8-40ef190c60f5@blackwall.org>
Content-Language: en-US
In-Reply-To: <36ff76fb-69af-436c-b0a8-40ef190c60f5@blackwall.org>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit

On 12/29/26 17:18, Nikolay Aleksandrov wrote:
> On 12/29/26 16:01, Minjun Choi wrote:
>> act_mirred can redirect packets from a device without link layer header,
>> for example an ip6gre tunnel, to the ingress of an Ethernet device. The
>> MAC header offset is then the start of the payload. The receive handlers
>> of the Ethernet device take the payload for the Ethernet header, and don't
>> check that it is long enough. Two of them write to it:
>>
>>  - The ebtables targets snat, dnat and redirect, if the device is a bridge
>>    port.
>>  - bond_handle_frame(), if the device belongs to a balance-alb bond that is
>>    a bridge port.
>>
>> With a payload of a few bytes that ends at skb->end, a part of the MAC
>> address is written to struct skb_shared_info. It can overwrite nr_frags,
>> and skb_release_data() then releases whatever is in frags[], which is not
>> initialized:
>>
>>   BUG: kernel NULL pointer dereference, address: 0000000000000008
>>   RIP: 0010:skb_release_data+0xc8/0x200
>>    consume_skb
>>    dummy_xmit
>>    dev_hard_start_xmit
>>    __dev_queue_xmit
>>    br_dev_queue_push_xmit
>>    br_forward_finish
>>    __br_forward
>>    br_flood
>>    br_handle_frame_finish
>>    br_handle_frame
>>    __netif_receive_skb_core
>>    netif_receive_skb
>>    tcf_mirred_to_dev
>>   Kernel panic - not syncing: Fatal exception in interrupt
>>
>> An unprivileged user can do this in a user and network namespace.
>>
>> Add an Ethernet header with zero addresses and the protocol of the packet
>> in this case. The bridge then drops the packet, because zero is not a valid
>> source address.
>>
>> Dropping these packets in act_mirred would break setups that work today:
>> if an L3 tunnel is redirected to the ingress of a dummy device, the packets
>> reach the IP stack.
>>
>> The bug was found, and this fix and changelog were written, with the help
>> of an AI assistant (Claude). It was tested in QEMU on x86-64, with KASAN
>> and with PREEMPT_RT: the reproducers for the bridge and for bonding do not
>> crash the kernel anymore. Ping still works between bridge ports with a
>> redirect to one of them, and from an L3 tunnel that is redirected to a
>> dummy device, with and without a macvlan on it.
>>
>> Fixes: 53592b364001 ("net/sched: act_mirred: Implement ingress actions")
>> Cc: stable@vger.kernel.org
>> Signed-off-by: Minjun Choi <sbfmt06@gmail.com>
>> ---
>> v2:
>>  - Fix this in act_mirred instead of the bridge, so that all receive handlers
>>    are covered (Nikolay Aleksandrov)
> 
> I did NOT propose this! Stop trying to fix something you and your bot clearly don't understand.
> Also this only papers over an instance of the real problem, it can still be triggered.
> Perhaps one way is through rx handler registration and the registrar can request packets
> to always have ethernet header before the handler is called, but that adds a check in the fast-path
> and deals only with rx_handler users, there surely are others.
> Also mirred has egress which needs to be audited, I'm pretty sure the same problems will exist there.

What I was trying to say is that it would be good if more people are included in the discussion, there could
be a better solution that doesn't require the fast-path to pay that check or alternatively we
might end up with the scattered checks in each separate driver if we can't come up with anything better.
So I'd stop generating patches about it until some consensus is reached.

 
