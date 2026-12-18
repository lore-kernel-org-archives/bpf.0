Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=213.133.104.62
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797605449;
	b=FDmgpFtr/Yn/TTzb+NtWzm/3E1l8YJREk/MkCrx8Enh5dsQBwOYR7z/a8O8RPmS37R+u
	 jIXQf2xW0aHiIEAoLOmokCnIcjvMlPcXa4yXgO47wigoauJlz6mxrWdIrQkpMZu28c5K6
	 H25uZnvERf0+nCi84ZNGs2gM208zel2jnjRHGCB8ceBuQbzRbtQFpRX4/ZfshVlr7NHrS
	 ZAVYF5LMwiKQgw90iTwp9B0JJpqVBvzl0fEHUMSLXIA4NoikdxKc4CnRLShhZZ8rGmfOj
	 waXBdP3fQ8p2QYDxaGKYLh3EHcVxk6DqzPbTPxv339GWRkyqhlV+VmLHGta2zniIW0g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797605449;
	h=DMARC-Filter:DKIM-Signature:Received:Received:Message-ID:Date:
	 MIME-Version:User-Agent:Subject:To:Cc:References:Content-Language:
	 From:In-Reply-To:Content-Type:Content-Transfer-Encoding:
	 X-Virus-Scanned;
	bh=XI6BMzKTLE93bJuhfGlUFyHAeFwHaSwBOsyS7Zcny9E=;
	b=DQcm/Avz1cB+FEXjXUBAsHqlrFZ+XWxbV4KUjoknJ8fW3WLZ7oAFUGhfaVqLixDxIwtJ
	 JtEdYMsnrJLWsU9hB31HzQDfLYGZZ/w3slYCFWlP197ubEkOtkzkZZOagomxDJtz+1V0r
	 lXlImIScobTDn3k9hNI1MVInip7iJRlRiStV1fYmySw6zP7YbEz89eMVvuBTFinVglM2N
	 OqAn/JXWvXwp9eESCg//wmRC53xlzZtQFAWs0qwOhVCGH8Eu7qwwo/yz0P6UVvdWfKVoY
	 GowNp6WQrcNBmOoMaBhgHdBoVjpSjoeglmDxGo71vOWGR1aW3G+3fUWGo1xubk7LBQg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=iogearbox.net;
	spf=pass smtp.mailfrom=iogearbox.net;
	dkim=pass header.d=iogearbox.net header.i=@iogearbox.net header.a=rsa-sha256 header.s=default2302 header.b=bx2JfwNl;
	arc=none smtp.remote-ip=213.133.104.62
Received: from www62.your-server.de (www62.your-server.de [213.133.104.62])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X448 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5DF62606A332;
	Fri, 18 Dec 2026 14:50:46 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 5DF62606A332
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=iogearbox.net
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=iogearbox.net
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=iogearbox.net header.i=@iogearbox.net header.a=rsa-sha256 header.s=default2302 header.b=bx2JfwNl
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=iogearbox.net; s=default2302; h=Content-Transfer-Encoding:Content-Type:
	In-Reply-To:From:References:Cc:To:Subject:MIME-Version:Date:Message-ID:Sender
	:Reply-To:Content-ID:Content-Description;
	bh=XI6BMzKTLE93bJuhfGlUFyHAeFwHaSwBOsyS7Zcny9E=; b=bx2JfwNlitoDGPF1O5L8TbcUBn
	+7I0R+myvxtQHPcjQ/C1FSokaqpA/MIJ388+RAf8uChJQT0cFtKfXW26bGInp1x0qm5JY3P05mHbS
	TB81bvjtIiX6bB8OU6SWOxEQcvBfwSe/dHbvNwfnkjvrgzRLsAAHlUu8anvzNDDojmV8fno5fXwo3
	Io+aN7qzNid/Vw/x+XsxC4ShSmK3plWAzNuQBCciafpCCIvLy7xdTV9wpHD3t3cvk5Ml4jQJgvOiA
	TnshH1P2Tn3NTxKjR9rOhFDf2ZVtVmBANtbxaKuPs5WvV0ETq0NOtFF7tdAxM2AGkLUCqDlfQuia+
	DarSpntA==;
Received: from sslproxy02.your-server.de ([78.47.166.47])
	by www62.your-server.de with esmtpsa  (TLS1.3) tls TLS_AES_256_GCM_SHA384
	(Exim 4.99.5)
	(envelope-from <daniel@iogearbox.net>)
	id 1xeZI5-000000008I5-332f;
	Fri, 18 Dec 2026 15:50:37 +0100
Received: from localhost ([127.0.0.1])
	by sslproxy02.your-server.de with esmtpsa  (TLS1.3) tls TLS_AES_256_GCM_SHA384
	(Exim 4.96)
	(envelope-from <daniel@iogearbox.net>)
	id 1xeZI5-000Cvp-1l;
	Fri, 18 Dec 2026 15:50:37 +0100
Message-ID: <773ff81d-5181-4c3b-8e2b-a0ef81d5b603@iogearbox.net>
Date: Fri, 18 Dec 2026 15:50:37 +0100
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
To: Nikolay Aleksandrov <razor@blackwall.org>,
 =?UTF-8?Q?Toke_H=C3=B8iland-J=C3=B8rgensen?= <toke@kernel.org>,
 bpf@vger.kernel.org
Cc: Alexei Starovoitov <ast@kernel.org>, Jakub Kicinski <kuba@kernel.org>,
 Jesper Dangaard Brouer <hawk@kernel.org>,
 Stanislav Fomichev <sdf@fomichev.me>,
 Kumar Kartikeya Dwivedi <memxor@gmail.com>, Mykola Lysenko
 <mykolal@meta.com>, Willem de Bruijn <willemb@google.com>,
 Paolo Abeni <pabeni@redhat.com>, Simon Horman <horms@kernel.org>,
 netdev@vger.kernel.org
References: <20261217134102.1002987-1-razor@blackwall.org>
 <87h5gb948d.fsf@toke.dk> <d3d161f5-7c89-4fc7-a3ef-13cfae7777ef@blackwall.org>
Content-Language: en-US
From: Daniel Borkmann <daniel@iogearbox.net>
In-Reply-To: <d3d161f5-7c89-4fc7-a3ef-13cfae7777ef@blackwall.org>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 8bit
X-Virus-Scanned: Clear (ClamAV 1.4.7/28215/Fri Dec 18 07:28:18 2026)

On 12/18/26 2:05 PM, Nikolay Aleksandrov wrote:
> On 17/12/2026 20:00, Toke Høiland-Jørgensen wrote:
>> Nikolay Aleksandrov <razor@blackwall.org> writes:
>>
>>> Hi,
>>> This series lets several BPF programs share the XDP hook of a network
>>> device.
>>
>> Nice to see this - thank you for taking it up!
>>
>> I have some comments on the design, though:
> 
> Hi Toke,
> 
> Thanks for the review!
> 
>>> 1. Links only, one attach type, the mode in link_create.
>>>     Links give each application ownership of its attachment and detach
>>>     automatically when the owner goes away, as with tcx and netkit. A
>>>     single BPF_XDP_INGRESS attach type is used because attach types are
>>>     scarce (BPF tokens track them in a 64-bit mask), and XDP already
>>>     names its modes with XDP_FLAGS_SKB_MODE and XDP_FLAGS_DRV_MODE.
>>
>> I think link-only attachment for multiprog with the automatic detach on
>> close is fine, but we already have an XDP link type, so why do we need a
>> new one for this? We could just introduce the before/after options for
>> the existing link type, and default to attaching at the end of the chain
>> if they are not specified? That also gets rid of the artificial split
>> between these multi-attach progs and the "legacy" progs. See also below.
> 
> Today a BPF_XDP link is exclusive and its verdict is final, and apps rely
> on nobody being able to attach next to them. If existing link silently becomes
> a chain member, anybody can insert before/after it. A separate attach type is also
> cleaner: link_create.flags carries the bpf_mprog placement bits exactly as for
> tcx and netkit, so the same libbpf and bpftool code handles all three.
> The attach type alone tells which semantics a link has. With BPF_XDP link_create.flags
> already holds the xdp mode flags and both BPF_F_BEFORE/BPF_F_REPLACE
> overlap XDP_FLAGS_HW_MODE/XDP_FLAGS_DRV_MODE. So the placement bits would have to
> move into the sub struct, and a new XDP flag would have to mark chain links, e.g.:
> 
>    /* this series */
>    attr.link_create.attach_type     = BPF_XDP_INGRESS;
>    attr.link_create.flags           = BPF_F_BEFORE;
>    attr.link_create.xdp.relative_fd = x_fd;
>    attr.link_create.xdp.mode        = XDP_FLAGS_DRV_MODE;
> 
>    /* reusing BPF_XDP */
>    attr.link_create.attach_type     = BPF_XDP;
>    attr.link_create.flags           = XDP_FLAGS_MULTI | XDP_FLAGS_DRV_MODE;
>    attr.link_create.xdp.relative_fd = x_fd;
>    attr.link_create.xdp.flags       = BPF_F_BEFORE;
> 
> So IMO it is cleaner and more consistent to use a new link type, and it helps
> us to clearly state for new programs that are loaded that they are for multi-prog
> XDP specifically (more below).
> 
>>> 2. bpf_mprog for ordering, revisions and queries.
>>>     BPF_F_BEFORE/BPF_F_AFTER placement, expected_revision and
>>>     BPF_PROG_QUERY behave exactly as for tcx and netkit, and libbpf and
>>>     bpftool reuse their mprog support. Reusing bpf_mprog keeps the XDP
>>>     specific part small: the wrapper, the legacy slot and XDP_NEXT
>>>     (items 3-5).
>>>
>>> 3. A wrapper program installed through XDP_SETUP_PROG.
>>>     Drivers see one ordinary XDP program, so no driver changes are
>>>     needed, stacked devices such as bonds propagate it unchanged, and
>>>     driver reference counting stays the same. The chain state is
>>>     allocated together with the wrapper because a driver may hold the
>>>     wrapper after the device is unregistered.
>>
>> This bit is very neat! :)
> 
> Thanks! :)
> 
>>> 4. The legacy program keeps a dedicated slot and runs last.
>>>     Netlink and BPF_XDP link users need no opt-in and keep their verdict
>>>     semantics. A device with only a legacy program does not use the
>>>     wrapper, so its fast path is untouched, unless its driver refused
>>>     to reinstall the legacy program when the last link went away.
>>>
>>> 5. A new XDP_NEXT verdict.
>>>     Every existing verdict, XDP_PASS included, is terminal, so passing a
>>>     packet on needs its own verdict, mirroring TCX_NEXT. XDP_NEXT from
>>>     the last link runs the legacy program, or means XDP_PASS without one,
>>>     and bpf_redirect_map() accepts XDP_NEXT as its lookup failure action,
>>>     so an AF_XDP program can leave packets without a socket to the next
>>>     program.
>>
>> I don't like this. The established convention in libxdp is that XDP_PASS
>> continues on to the next program (libxdp technically makes it
>> configurable, but in practice what we've seen is the XDP_PASS==next
>> program semantics). I can see the need for a program to be able to
>> specify that it wants to short-circuit the multi-prog logic in some rare
>> cases, but then let's make that the new code, and keep "XDP_PASS as
>> chain" the default.
>>
>> This also helps with the incremental deployment issue: with the new
>> attach and return codes, all users need to update before they can be
>> part of the chain in arbitrary places.
> 
> This follows tcx and netkit, where TCX/NETKIT_NEXT continue and TCX/NETKIT_PASS
> are terminal, and classic tc programs run after the tcx chain. Making XDP_PASS
> continue also overloads it: it would mean "deliver to the stack" or
> "run the next program" depending on what others attach after a program
> which the program cannot know. A program that wants the packet to reach
> the stack would need a new code for what XDP_PASS means today. It also changes
> the meaning of every existing program's XDP_PASS without its consent - a packet
> it handed to the stack could then be redirected or dropped by a program attached after it.
> 
> libxdp can make that choice because every component goes through it,
> and even there it is configurable per program (chain_call_actions) so
> a fixed rule in the kernel would be less flexible than libxdp itself.
> libxdp keeps working unchanged on top of this - its dispatcher is
> attached through netlink, takes the legacy slot and coexists with multi
> links.
> 
> Since this is a new API, programs attached as multi links are explicitly
> written to share the hook and explicitly return XDP_NEXT where they want
> the packet to continue so that decision stays with the program's
> author. That keeps tcx, netkit and xdp consistent - one set of semantics
> for all bpf_mprog users, with the same libbpf and bpftool support.
> This was an intentional design choice.
> 
>> As an example, say I install a DDOS protection application from a vendor
>> that uses XDP, and then I want to run my own program *after* that. With
>> the "legacy program always at the end" semantics of this series that is
>> not possible unless the vendor updates and explicitly supports is. But
>> if the existing program just becomes part of the chain, that is no
>> longer an issue, and all existing programs can seamlessly take advantage
>> of the mprog support. It also makes it quite straight-forward to make
>> libxdp just wrap this functionality when it is available (which was
>> always my plan :)).
> 
> Yep, that is a fair limitation of the current version - a new program can run
> before the vendor's, but not after it unless the vendor moves to multi
> link and I think that is the right default. Existing users keep the guarantee
> they have today, their verdict is final and nothing runs after them. Moving
> to a multi link is a small change for the vendor, the attach call and XDP_NEXT
> where it wants to pass packets on, and BPF_F_BEFORE/AFTER then let anybody
> run after it.
> 
> Alexei, Daniel: any preference between keeping the tcx model and Toke's defaults?

strong preference on keeping the XDP model consistent with tcx, it would
be very awkward and confusing when mapping programs from XDP <-> tcx if
from uapi PoV on one side the _PASS semantics mean _NEXT. That libxdp has
chosen to establish such convention internally should not dictate the uapi
side given as mentioned this inconsistency will bite everyone consuming the
two attach flavors outside of libxdp, and I'd rather prefer if this can be
resolved in user space on libxdp side internally; you mentioned this can
be made configurable inside libxdp so I'd go that route or alternatively
if you make libxdp expose new APIs for multi-attach case.

Thanks,
Daniel
