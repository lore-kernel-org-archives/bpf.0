Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.49
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797599147;
	b=qj7fVoCJOq8cwxJEbWnHrcylrtBKP+AVqK5ZTD5KvqbcqUvbd8FB8Y9hSpDGPNbIouJ+
	 kzrkTs1O5+IytkjPRsaz+BmByWugPlBS3zWLvv+m+93Ighp7tT9YHG5DQm2u6WQXZJz3V
	 N/IeqpYKNepldUsb/2gHrNpv2m7GGFerG3QPgkyAQTWgERJM2XV2lPqNa50nMJXCqa+/6
	 Tz04BwT+/m0wrxWR5Yqa3YUd2uuZh+ks4kIVj9ZiPO+riehWnK30eRVzRpgdDyj5snJAK
	 FgwAF/+beELO7gdswSiC+1qty/oGJOg1tnOSl5pro5gvgYwUSxb+lHXDnx02WshC6YQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797599147;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Message-ID:Date:MIME-Version:User-Agent:Subject:Content-Language:To:
	 Cc:References:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding;
	bh=Au5Wianyfovk3hu2YhsM/bBSiQ18RMqURLH3if1nEXk=;
	b=jmZwUpzNxQ7JRSqHBKlYWUDIL/Qc7OornloPY0pmxqAFmr7rxbOgoRvswxq17hzegzo2
	 NFSxJFkbyt4ssXmNVa3ND2m4PPtT+53fA0aPaQhAiN7Cmlg0nbbXpIzdHpRXE8wxRaIe8
	 9FLBOdWNSWW3E6j3ezAENly+dy6tEUFjL2DhPB8RlIUICbKL/sjSo/H68khyFNynNC0ly
	 TLy8hTIZ7iqN+X6+xwxfdH4+Hu5DycR+bafK3zniwak7cv+cBw2ZlZfsU3cf15P+2VHgY
	 euEjN/a40V4rcDfx7XwBvzEo5AZmYmVGIUbPAPy7XFYYJO76DjoBHoC+faWaW4E4Nbg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=blackwall.org;
	spf=none smtp.mailfrom=blackwall.org;
	dkim=pass header.d=blackwall.org header.i=@blackwall.org header.a=rsa-sha256 header.s=google header.b=mi9yi4mL;
	arc=none smtp.remote-ip=209.85.221.49
Received: from mail-wr1-f49.google.com (mail-wr1-f49.google.com [209.85.221.49])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1F013606A6A7
	for <bpf@vger.kernel.org>; Fri, 18 Dec 2026 13:05:46 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 1F013606A6A7
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=blackwall.org
Authentication-Results: smtp.subspace.kernel.org; spf=none smtp.mailfrom=blackwall.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=blackwall.org header.i=@blackwall.org header.a=rsa-sha256 header.s=google header.b=mi9yi4mL
Received: by mail-wr1-f49.google.com with SMTP id ffacd0b85a97d-4ec2361c706so1159132f8f.3
        for <bpf@vger.kernel.org>; Fri, 18 Dec 2026 05:05:46 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=blackwall.org; s=google; t=1797599145; x=1798203945; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from:references
         :cc:to:content-language:subject:user-agent:mime-version:date
         :message-id:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=Au5Wianyfovk3hu2YhsM/bBSiQ18RMqURLH3if1nEXk=;
        b=mi9yi4mLGaz7ULxCQYhMHk3rDwj2yDwey72UEJEveUScAINhajfmTK+todt52ApmR6
         pbdHAJwWJ/2UlvB/3WW8wQw/vRU/Ucz+7xvK/vNbJPMlpg4zpWPiVNSmE3Y+QPToJcal
         CSa1hEjaSgWKuxFot7zKsPWalE0I2/zyp4rORn7wCOA4LF5QQqvo34/ukRlQS7E0Tg4r
         TwNSqQDtS3OGt14ZeG8aFvPF7hlwK47nY6/TJuljjWVgVE/5qXp1uC9ZlOlCUEQlMqap
         9OxXfxve9VKNikyX3pN73qYd9ZToaQJWRQCaJ6ofehHU8N+PMLbvpmMacL+iswhABnLz
         AJMg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797599145; x=1798203945;
        h=content-transfer-encoding:content-type:in-reply-to:from:references
         :cc:to:content-language:subject:user-agent:mime-version:date
         :message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=Au5Wianyfovk3hu2YhsM/bBSiQ18RMqURLH3if1nEXk=;
        b=I+PfZJwnUj2jGqdTuj1oQ2FIU/z1WGsTRl963jun2Ggmc8R2ZHVN/iFIsmY1Y/dO2h
         WlOnpuLk3Sj7bMJ/MN8paeEldGFJ8fXrSpZ5J+Z2OvjH+6Hibj7/DhBFbfVW148/S7JT
         Q3P6E0nv00upnBWRjk8hQ6u9Dr6rEzDW1mrX6iIzZ+xG+oCoEFjMNd8VUvlJddeL3Xwe
         VxMyrnoFYaVTBvZvVGrZ3hxc0AY45109etcmkHuvFQRGpSIJbsIBwmgIWMHs6UOVJbbj
         w4/ytNMRwV1wiakOrjrBHu/yrSY8pEdsLi7U6QqL5+LFWBO4jU0urNPA13AY+5YGcL/c
         Vuiw==
X-Forwarded-Encrypted: i=1; AL+hErGEBgixz/XW7xWfsEkIQW41njBOMFRIO3a6puFjGZU5KTsu0sDPkSF0jNPMnvjHQGrtLgU=@vger.kernel.org
X-Gm-Message-State: AB4q+uH7CPXiw/rXDw1dZvYU1aiDchdgvJ90z24Om6IjptMpd/1XB67x
	LFxt+tXs3e+gjC+d1JGL73L07gpP4oj55msJcN0g20lovefji0rp2EUwh07v9zY6Jpk=
X-Gm-Gg: AZFdTZcMHS/wHjdYj4WNwLgm06Lkcm+BFZ2ppn5/nNCirKjGxNGdA7tI/1CEfFvrcAN
	kcsXWFL4vFfENEJJt3kln/KKQUYV9SZjg6rjUTFTFjivdBZ9G7fE1zKQgXxHpk5gRG/XIXjn3YB
	oEZM5m0a6GhDt5bKV6sSu6cExH0CT1VPqnRUYWQVojuy0m+nineqPBLQ08wZGs77nsk+tHmSI3E
	T9t1dhF/jU92gICt7uVja/oZrPDWf6oWiqstDC/BWr7VWi82mmD5ZK+gSRtz7EpUVXoTuQuaUmV
	AHqsSrouv6fFxWn72kUzp15Z5ou0L4ikkwO0lor4hBEio4XRanVqo3/giOl8fs/rSHQdSWUpVNS
	cMWOxkNghcZUTjJEG3JUXGoT1A7Y260gLdXh4M3m9ji0wBCnKn31sIJw7AZqYcB4+vTPkuKFGuD
	dU5BHRZqI0aV0aFjyoPK4b9HmFat5JvEOCWbydzpH5zRl9y3Lk+TRKZBpxNXUy0a3qR5KUmbMY7
	sVxE54nBss8y/O2FJmj+TnECiSh6s+6ez7Y7vdVVhpsiYWeh8mq9XT+vsRfbvI08dexnoR4OWXf
	+kxDZEBWurmTH7Iafn5Q8g3bpirw+N0SDp7ZiB1g/1XsrBqMYurNtK9v9WSps3Qq/S2I3ckhCdX
	h+yAo
X-Received: by 2002:a05:6000:2002:b0:4eb:1151:b332 with SMTP id ffacd0b85a97d-4ec1d6a6215mr10014294f8f.37.1797599145194;
        Fri, 18 Dec 2026 05:05:45 -0800 (PST)
Received: from [192.168.0.161] (78-154-14-127.ip.btc-net.bg. [78.154.14.127])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4ed325d63a4sm5353713f8f.29.2026.12.18.05.05.44
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Fri, 18 Dec 2026 05:05:44 -0800 (PST)
Message-ID: <d3d161f5-7c89-4fc7-a3ef-13cfae7777ef@blackwall.org>
Date: Fri, 18 Dec 2026 15:05:43 +0200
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
To: =?UTF-8?Q?Toke_H=C3=B8iland-J=C3=B8rgensen?= <toke@kernel.org>,
 bpf@vger.kernel.org
Cc: Alexei Starovoitov <ast@kernel.org>,
 Daniel Borkmann <daniel@iogearbox.net>, Jakub Kicinski <kuba@kernel.org>,
 Jesper Dangaard Brouer <hawk@kernel.org>,
 Stanislav Fomichev <sdf@fomichev.me>,
 Kumar Kartikeya Dwivedi <memxor@gmail.com>, Mykola Lysenko
 <mykolal@meta.com>, Willem de Bruijn <willemb@google.com>,
 Paolo Abeni <pabeni@redhat.com>, Simon Horman <horms@kernel.org>,
 netdev@vger.kernel.org
References: <20261217134102.1002987-1-razor@blackwall.org>
 <87h5gb948d.fsf@toke.dk>
From: Nikolay Aleksandrov <razor@blackwall.org>
In-Reply-To: <87h5gb948d.fsf@toke.dk>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 8bit

On 17/12/2026 20:00, Toke Høiland-Jørgensen wrote:
> Nikolay Aleksandrov <razor@blackwall.org> writes:
> 
>> Hi,
>> This series lets several BPF programs share the XDP hook of a network
>> device.
> 
> Nice to see this - thank you for taking it up!
> 
> I have some comments on the design, though:
> 

Hi Toke,

Thanks for the review!

>> 1. Links only, one attach type, the mode in link_create.
>>     Links give each application ownership of its attachment and detach
>>     automatically when the owner goes away, as with tcx and netkit. A
>>     single BPF_XDP_INGRESS attach type is used because attach types are
>>     scarce (BPF tokens track them in a 64-bit mask), and XDP already
>>     names its modes with XDP_FLAGS_SKB_MODE and XDP_FLAGS_DRV_MODE.
> 
> I think link-only attachment for multiprog with the automatic detach on
> close is fine, but we already have an XDP link type, so why do we need a
> new one for this? We could just introduce the before/after options for
> the existing link type, and default to attaching at the end of the chain
> if they are not specified? That also gets rid of the artificial split
> between these multi-attach progs and the "legacy" progs. See also below.
> 

Today a BPF_XDP link is exclusive and its verdict is final, and apps rely
on nobody being able to attach next to them. If existing link silently becomes
a chain member, anybody can insert before/after it. A separate attach type is also
cleaner: link_create.flags carries the bpf_mprog placement bits exactly as for
tcx and netkit, so the same libbpf and bpftool code handles all three.
The attach type alone tells which semantics a link has. With BPF_XDP link_create.flags
already holds the xdp mode flags and both BPF_F_BEFORE/BPF_F_REPLACE
overlap XDP_FLAGS_HW_MODE/XDP_FLAGS_DRV_MODE. So the placement bits would have to
move into the sub struct, and a new XDP flag would have to mark chain links, e.g.:

   /* this series */
   attr.link_create.attach_type     = BPF_XDP_INGRESS;
   attr.link_create.flags           = BPF_F_BEFORE;
   attr.link_create.xdp.relative_fd = x_fd;
   attr.link_create.xdp.mode        = XDP_FLAGS_DRV_MODE;

   /* reusing BPF_XDP */
   attr.link_create.attach_type     = BPF_XDP;
   attr.link_create.flags           = XDP_FLAGS_MULTI | XDP_FLAGS_DRV_MODE;
   attr.link_create.xdp.relative_fd = x_fd;
   attr.link_create.xdp.flags       = BPF_F_BEFORE;

So IMO it is cleaner and more consistent to use a new link type, and it helps
us to clearly state for new programs that are loaded that they are for multi-prog
XDP specifically (more below).

>> 2. bpf_mprog for ordering, revisions and queries.
>>     BPF_F_BEFORE/BPF_F_AFTER placement, expected_revision and
>>     BPF_PROG_QUERY behave exactly as for tcx and netkit, and libbpf and
>>     bpftool reuse their mprog support. Reusing bpf_mprog keeps the XDP
>>     specific part small: the wrapper, the legacy slot and XDP_NEXT
>>     (items 3-5).
>>
>> 3. A wrapper program installed through XDP_SETUP_PROG.
>>     Drivers see one ordinary XDP program, so no driver changes are
>>     needed, stacked devices such as bonds propagate it unchanged, and
>>     driver reference counting stays the same. The chain state is
>>     allocated together with the wrapper because a driver may hold the
>>     wrapper after the device is unregistered.
> 
> This bit is very neat! :)
> 

Thanks! :)

>> 4. The legacy program keeps a dedicated slot and runs last.
>>     Netlink and BPF_XDP link users need no opt-in and keep their verdict
>>     semantics. A device with only a legacy program does not use the
>>     wrapper, so its fast path is untouched, unless its driver refused
>>     to reinstall the legacy program when the last link went away.
>>
>> 5. A new XDP_NEXT verdict.
>>     Every existing verdict, XDP_PASS included, is terminal, so passing a
>>     packet on needs its own verdict, mirroring TCX_NEXT. XDP_NEXT from
>>     the last link runs the legacy program, or means XDP_PASS without one,
>>     and bpf_redirect_map() accepts XDP_NEXT as its lookup failure action,
>>     so an AF_XDP program can leave packets without a socket to the next
>>     program.
> 
> I don't like this. The established convention in libxdp is that XDP_PASS
> continues on to the next program (libxdp technically makes it
> configurable, but in practice what we've seen is the XDP_PASS==next
> program semantics). I can see the need for a program to be able to
> specify that it wants to short-circuit the multi-prog logic in some rare
> cases, but then let's make that the new code, and keep "XDP_PASS as
> chain" the default.
> 
> This also helps with the incremental deployment issue: with the new
> attach and return codes, all users need to update before they can be
> part of the chain in arbitrary places.
> 

This follows tcx and netkit, where TCX/NETKIT_NEXT continue and TCX/NETKIT_PASS
are terminal, and classic tc programs run after the tcx chain. Making XDP_PASS
continue also overloads it: it would mean "deliver to the stack" or
"run the next program" depending on what others attach after a program
which the program cannot know. A program that wants the packet to reach
the stack would need a new code for what XDP_PASS means today. It also changes
the meaning of every existing program's XDP_PASS without its consent - a packet
it handed to the stack could then be redirected or dropped by a program attached after it.

libxdp can make that choice because every component goes through it,
and even there it is configurable per program (chain_call_actions) so
a fixed rule in the kernel would be less flexible than libxdp itself.
libxdp keeps working unchanged on top of this - its dispatcher is
attached through netlink, takes the legacy slot and coexists with multi
links.

Since this is a new API, programs attached as multi links are explicitly
written to share the hook and explicitly return XDP_NEXT where they want
the packet to continue so that decision stays with the program's
author. That keeps tcx, netkit and xdp consistent - one set of semantics
for all bpf_mprog users, with the same libbpf and bpftool support.
This was an intentional design choice.

> As an example, say I install a DDOS protection application from a vendor
> that uses XDP, and then I want to run my own program *after* that. With
> the "legacy program always at the end" semantics of this series that is
> not possible unless the vendor updates and explicitly supports is. But
> if the existing program just becomes part of the chain, that is no
> longer an issue, and all existing programs can seamlessly take advantage
> of the mprog support. It also makes it quite straight-forward to make
> libxdp just wrap this functionality when it is available (which was
> always my plan :)).
> 

Yep, that is a fair limitation of the current version - a new program can run
before the vendor's, but not after it unless the vendor moves to multi
link and I think that is the right default. Existing users keep the guarantee
they have today, their verdict is final and nothing runs after them. Moving
to a multi link is a small change for the vendor, the attach call and XDP_NEXT
where it wants to pass packets on, and BPF_F_BEFORE/AFTER then let anybody
run after it.

Alexei, Daniel: any preference between keeping the tcx model and Toke's defaults?

Cheers,
  Nik

> -Toke


