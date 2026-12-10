Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=170.10.129.124
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796932920;
	b=2PWRBNof4M4EKctoLozfqbMIcDxEmVfj9yKIv/2Hot/YHiBF6Aagx/Yp7Pa+IOTbe3YS
	 mw5aXTnb+JQt6UUP2kcORH8uQipB1yAUqiNmo1fFvh2kGBna8+DO4D4KN4ohpYzcnfHB4
	 ryGNYWwYzI3qxRV+eIqIOS69JpuarZDtMiv24dgR/5RjTp6Gaw4wO3GI2NyoJRiabLQk3
	 bf0vuaSumJdPSO7MiS/mGkgEBNOO+ymi5QpiA+5nrsKXH+H2a5FnW2rQ1MSijy2FUSccb
	 APgi6KWeXNKovoqgDZtegjjmrYpEMsUU6kNFzrVMoxk7Z9uJ4/61Y7jF9arGwVYaR1w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796932920;
	h=DMARC-Filter:DKIM-Signature:Received:X-MC-Unique:
	 X-Mimecast-MFC-AGG-ID:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:
	 Content-Type:Mime-Version:Subject:From:In-Reply-To:Date:Cc:
	 Content-Transfer-Encoding:Message-Id:References:To:X-Mailer;
	bh=hy2xXJPBcz8OK+OWlf7pkhuU0N2ppqi9PFiWIMFq3xA=;
	b=5F/vKdEQP3mI5FohH+Gtaqsk/v0A4jaX2LlkQMpeqPFxsqrgOZig9cslPmckgUgme9du
	 hFxm+vKnAvUWY6cHIMm2egIfc8LnqM8KOvqQ6NfehxNyS6CMMV00RFkmtfJPqzVw5tTHn
	 pHNAxswcvCfPSCiko4BbtSGkifBAk/PJpmCDLCx1EHfODNKMCnBGzs4KpK4dsPhAH8Vpz
	 WimEaGhqfdbWH3x2/qx8sl9FKhbiDRA6YHQnKwkRPAVegBylcGM8Rq2vvVqk/4faY6lFe
	 j6AgiRjEcOj9cMj2a1P8jZImzHAULuLp7ecGtEmVtRQOSpDYaWiXP9zzcPQyGWaWd6w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=redhat.com;
	spf=pass smtp.mailfrom=redhat.com;
	dkim=pass header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=FZEBx6SI;
	dkim=pass header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=google header.b=F2ySw3Wl;
	arc=none smtp.remote-ip=170.10.129.124
Received: from us-smtp-delivery-124.mimecast.com (us-smtp-delivery-124.mimecast.com [170.10.129.124])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BB774606A336
	for <bpf@vger.kernel.org>; Thu, 10 Dec 2026 20:01:59 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org BB774606A336
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=redhat.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=redhat.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=FZEBx6SI;
	dkim=pass (2048-bit key) header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=google header.b=F2ySw3Wl
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=redhat.com;
	s=mimecast20190719; t=1796932918;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=hy2xXJPBcz8OK+OWlf7pkhuU0N2ppqi9PFiWIMFq3xA=;
	b=FZEBx6SILd+nkkGkeELikAoXEfXtWmK5UyJt4bYt3vG68ye4l4kkV0DioLMLzclFkr9S4e
	HjDH1g4i4jaTqgtyPOXFs+XkzAhj9zouwqBnQ2NGyN0xzkiTiqqOgikJPHac/pbhLNtRbz
	2xGQxTL91W4NVe6SVBfTw/oOqbAX9cg=
Received: from mail-dy1-f199.google.com (mail-dy1-f199.google.com
 [74.125.82.199]) by relay.mimecast.com with ESMTP with STARTTLS
 (version=TLSv1.3, cipher=TLS_AES_256_GCM_SHA384) id
 us-mta-607-mEf3ZSgOMFSWDbHEUM05-g-1; Thu, 10 Dec 2026 20:01:56 +0000
X-MC-Unique: mEf3ZSgOMFSWDbHEUM05-g-1
X-Mimecast-MFC-AGG-ID: mEf3ZSgOMFSWDbHEUM05-g_1796932915
Received: by mail-dy1-f199.google.com with SMTP id 5a478bee46e88-375bac6bd21so131672eec.0
        for <bpf@vger.kernel.org>; Thu, 10 Dec 2026 12:01:56 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=redhat.com; s=google; t=1796932915; x=1797537715; darn=vger.kernel.org;
        h=to:references:message-id:content-transfer-encoding:cc:date
         :in-reply-to:from:subject:mime-version:content-type:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=hy2xXJPBcz8OK+OWlf7pkhuU0N2ppqi9PFiWIMFq3xA=;
        b=F2ySw3Wlzpb485n9kJE2rdCHi6ZtJC6WFG52XRFACxK/mMgbFNfO53MuMTxwIFga4V
         GKGQFP2eiMqkEFQN93QNf2IcExi1Bn55WW9Y2ng+quwopVdI4VGcWOk/QboebCRXx4MP
         1kYnt45aAoiW16ACkhyZ3lFUwiclupbkBQKDGJK46CefSR0z0Rk/i9/FFm4uTrFG/ht4
         ejS0f1HnzE/mwK0X8i7PTcqtc2UjCuiD84228mdQwtKJXo7ZqU5aYFOnaB14RpWaAJR5
         EvjCFXbYdai8tn6PWA1Loswx+mOfhrKpQ/UD8qvLMIF1nntxX5YnI/7FycMotX8/+zxq
         yzpg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796932915; x=1797537715;
        h=to:references:message-id:content-transfer-encoding:cc:date
         :in-reply-to:from:subject:mime-version:content-type:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=hy2xXJPBcz8OK+OWlf7pkhuU0N2ppqi9PFiWIMFq3xA=;
        b=DjKhvefxrnTheDPOX39vDzGEsAZRmlPnhz5xMdm5EOOngph8hjFnj/dOnc/azfStt5
         hWDF2B6fgGQkPB0eGoJeBUQCwtBmrM1FzUQPJ4plp7cXL1A+vP3CM1oTIHFAVhH/sqcs
         GqhqhIxCAWmAlUdOyBRDQFl/zHmkDvl+M6vw4GjqMgjgCPnnKJH6mHjAzkdjzkEYyoZ2
         ZDocH23syKt0bNAaeZWX6SJ+aQzS9VTBwwNP8gJh1ZXI425tV6+57chsJQkbl5Fo3nXs
         FX7quykeQLy2ZBPklCfzD5GC/aHoTjdVDUxkHbSRPuNTsXQ9iyJVkk2ufJ7oK1CP3Q7a
         Viig==
X-Gm-Message-State: AB4q+uEgvOdHvMwc+xAvqgsU+bJpun8BzRx9bBDhWracgKb7gfVrjS0K
	wb7iVdKVfb1h4E4+kaRwTDTfmBt0YmsGi5aul839Y3aQOcyvULcjWNhyjdHzOjIbo01Jl7u0leI
	82JsP+G84vueoaMgRYBlh0qHFLiQ5qiJc2EhzqOCEqNeSsw7pxfV0Fg==
X-Gm-Gg: AZFdTZd8fK5Md+/byej8+e9UAlY71uCXCJatFirayxF2wbro2xlJdHIFmkuaBe1dKvG
	cKgf7hI6Byhymz/vRfjPJrGrsSt/1LKvycUoM8i0Fe+BNHVf3WskxH8fM7LFaboUZSRWxHepCoe
	MZSNGHtkA9vti4vD6PJb34CKNEXh7wL9Cw0PAJi/JM4R9Tl3YNYb2//00rK2E8orG42/u8l+7Cl
	0fqko3AmZD+9mB2GODhCbWZ2AlJHlF2LiQM5vphnZZ5D1konKCcM89fzz/GdQhpNRN6K/ul4oRL
	xjOiGxvZsI4HTTSR+/aEpq8Tyj9I0yrQ+vk3jhQ/ArU7lHMQ11l5aNIEf6ZLSNv8O4EosvDXDjE
	PPVdtibXnkpnLdnuvHC23xFCgqFn4yZSQR/Aw2dUgL69ZNtzGQ3MFftYgEDBrtuYKCVzu
X-Received: by 2002:a05:693c:880f:10b0:386:d466:51f1 with SMTP id 5a478bee46e88-389e39d633emr93354eec.4.1796932915087;
        Thu, 10 Dec 2026 12:01:55 -0800 (PST)
X-Received: by 2002:a05:693c:880f:10b0:386:d466:51f1 with SMTP id 5a478bee46e88-389e39d633emr93322eec.4.1796932914402;
        Thu, 10 Dec 2026 12:01:54 -0800 (PST)
Received: from smtpclient.apple ([24.5.221.194])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-389e3558c7dsm444075eec.11.2026.12.10.12.01.52
        (version=TLS1_2 cipher=ECDHE-ECDSA-AES128-GCM-SHA256 bits=128/128);
        Thu, 10 Dec 2026 12:01:53 -0800 (PST)
Content-Type: text/plain;
	charset=utf-8
X-Mailing-List: bpf@vger.kernel.org
List-Id: <bpf.vger.kernel.org>
List-Post: <mailto:bpf@vger.kernel.org>
List-Help: <mailto:bpf+help@vger.kernel.org>
List-Subscribe: <mailto:bpf+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:bpf+unsubscribe@vger.kernel.org>
List-Owner: <mailto:bpf+owner@vger.kernel.org>
Precedence: list
Mime-Version: 1.0 (Mac OS X Mail 16.0 \(3901.100.1.1.12\))
Subject: Re: [RFC PATCH bpf-next 2/5] x86/fpu: Implement user SIMD register
 access
From: Derek Parker <deparker@redhat.com>
In-Reply-To: <3fd65f55-2656-4c9e-83bd-d0036ab57e13@intel.com>
Date: Thu, 10 Dec 2026 12:01:42 -0800
Cc: bpf@vger.kernel.org,
 ast@kernel.org,
 daniel@iogearbox.net,
 andrii@kernel.org,
 eddyz87@gmail.com,
 memxor@gmail.com,
 tglx@kernel.org,
 mingo@redhat.com,
 bp@alien8.de,
 dave.hansen@linux.intel.com,
 x86@kernel.org,
 mhiramat@kernel.org,
 oleg@redhat.com,
 peterz@infradead.org,
 rostedt@goodmis.org,
 linux-trace-kernel@vger.kernel.org,
 linux-kernel@vger.kernel.org,
 linux-kselftest@vger.kernel.org
Content-Transfer-Encoding: quoted-printable
Message-Id: <D84DC964-B60D-451F-B9B0-F60D2441632B@redhat.com>
References: <20261208213000.2441599-1-deparker@redhat.com>
 <20261208213000.2441599-3-deparker@redhat.com>
 <976d3d02-f650-48e3-ac15-79f15cb8bb8c@intel.com>
 <0C0F079D-5C75-4817-930C-FFB061A35426@redhat.com>
 <3fd65f55-2656-4c9e-83bd-d0036ab57e13@intel.com>
To: Dave Hansen <dave.hansen@intel.com>
X-Mailer: Apple Mail (2.3901.100.1.1.12)


>=20
> On Dec 10, 2026, at 10:04=E2=80=AFAM, Dave Hansen =
<dave.hansen@intel.com> wrote:
>=20
> On 12/8/26 17:59, Derek Parker wrote:
>> Sorry for the mistake, and huge thanks for the quick review, which =
let
>> me catch and correct this.
>=20
> I'm curious, though. How did this mistake happen?
>=20
> For you, this might have been a one-off. But maintainers right now are
> seeing a collectively large number of these kinds of "mistakes".
>=20
> I'm wondering how we might help contributors so fewer of these occur
> since each of them takes valuable maintainer and reviewer time.
>=20

I had this original patch series around from utilizing an agent to
quickly develop a proof of concept on the idea of reading floating
point registers from an eBPF probe for tracing. At that point, I had
a script which would send the series for a quick internal review and
sanity check of the eBPF side direction. Once I eventually continued
to develop past original POC, removing the obviously wrong FPU /
other low-level code in favor of simply using existing higher level
functionality already utilized by PTRACE_GETREGSET, for example,
doing more refactoring and cleanup, I intended to send the newer
series out for a more formal yet still internal review.

I am a new kernel contributor so I was wary of formatting things
correctly, signing off correctly, and essentially trying not to make
any faux pas which I clearly ended up doing anyways. Due to an error
running my script to send a newer patch series for private review,
the wrong series was sent out for real. This is my first contribution,
and as such I am building the muscle memory of sending out patches for
review correctly, whereas typically any repo I am working in would
have the flow of pushing to my own fork, deliberately opening a PR,
etc... Not making any excuses, but I will be sure not to make such
a mistake in the future.

I appreciate that it takes time to review patches, and with more than
ever coming in lately, there is more noise, and I'm sorry to have
contributed to that. I should have caught this earlier and sent a
reply to disregard as to try and prevent the wasted time in reviewing,
as I would similarly have closed out an erroneously created PR/MR/CL
to indicate it was abandoned.

I have sent in the correct patch to the correct set of maintainers:

=
https://lore.kernel.org/bpf/20261209182601.2492487-1-deparker@redhat.com/

I'm wary of filling people's inboxes with even more noise and replies to
this thread, so I will end again with yet another apology for the noise.

Derek

