Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796109791;
	b=JK6FTr1NewQ5jPw/MWpRYYvVtVB5GaFfkHwS4929Ny3RTes7QzdGu96ohVLhsnUupug5
	 tvdBTbHhL/xKXRFvDL2F2VmgEkjK7tGm08vym+Sb6SrdVl/t27Om6L/4jOJdkQ6qKUZFO
	 CURMNujF+CMOsElsFM6/aJNyynikAgD2P1aBpD4HxCMTGVr/weyHVzTY+0ztVOVf6jJra
	 GayenZAgCtl7YCLNM1Ue7SaaLPEj2quCwWKX/+q+QvJHJhdOc60VMrcmR0Y+MthdFDRfo
	 vvXPETHTLqiLGPvlflBj8VqZHAXrFjFmKQ3vWYNtZUz01kEXTiBQm92xsEr8/UCJnLA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796109791;
	h=Received:DKIM-Signature:From:To:Cc:Subject:In-Reply-To:References:
	 Date:Message-ID:MIME-Version:Content-Type:Content-Transfer-Encoding;
	bh=1Khug+0IsjAoJCQVENE7/zmQPSdoeNOtYIPjQAp9ml0=;
	b=4arI5guPMRkygwJTPKmmRr089Oetwnq5CKHb83EOEp3CdoBg1OzB5zMqqwwCH67zjq7k
	 hQj0rTedJ9yyfgmNCVbmUKu8TdajFYJNyihbXL1lox24MZJgxZjoMgCeuRfjj4wJ9FLWx
	 gKh1O5nfa+mlfw5RqNqFzowC5Lvg2w5ozsCm2m1Uvdodt9j2ex4Bgz21AV2QUY78cSH6m
	 UpgOtN2D6+V071U0RHru5YOfTd4FPYtyuLkJYo97ESZ6sj+aplzzzQ7SJK4tglOnuckKl
	 YAZzo22eqQB27DVMehXLFoFz7/pTAQP/pV3tXZhP3RUPW90FecEIJiKuHWj4f3rxB3w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=apONUh7Q;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6DCB2606A690;
	Tue,  1 Dec 2026 07:23:11 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=apONUh7Q
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 8FEA71F00898;
	Tue,  1 Dec 2026 07:23:10 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796109791;
	bh=1Khug+0IsjAoJCQVENE7/zmQPSdoeNOtYIPjQAp9ml0=;
	h=From:To:Cc:Subject:In-Reply-To:References:Date;
	b=apONUh7Q2TI8tW8Rc6cT7QFjxJy5Qa5yFTZHoJ6h17CDnxy4okcGR5MKcQX/jLbgJ
	 dltLgTawx2mPnY2merQtBtKmVZw9WQjlHxqtGFxZCFjtNXy7niIJeRfiBBaASW+YIC
	 /K6b33yjTF3fx5wV39AEh8058YKvErD2E/ix1WRD4Xm1i5OIRDh80PaGe0XksvJ0Qg
	 bld+2zXzxU8dAjTqsy38yzqMAB/FV5S8VnieLBfoaWsyzjAz10ckteaY3/+9BrxUXA
	 VonUca4Ads70amUDFbdAYhXmtx89rAymccJ59Z6W80cvwN9ClvZOvFO9vOAmZzphZA
	 9qpYI3oyWWJ9A==
From: =?utf-8?B?QmrDtnJuIFTDtnBlbA==?= <bjorn@kernel.org>
To: Jason Xing <kerneljasonxing@gmail.com>
Cc: willemb@google.com, magnus.karlsson@intel.com,
 maciej.fijalkowski@intel.com, sdf@fomichev.me, davem@davemloft.net,
 edumazet@kernel.org, kuba@kernel.org, pabeni@redhat.com, horms@kernel.org,
 netdev@vger.kernel.org, bpf@vger.kernel.org, stable@vger.kernel.org
Subject: Re: [PATCH net v3 2/2] xsk: fill in header offsets for TX checksum
 offload
In-Reply-To: <CAL+tcoDPcWeawPzgRpKepGLa5d8-CXtPRkKED4-yUXTzHKtvkw@mail.gmail.com>
References: <20261129111056.11124-1-kerneljasonxing@gmail.com>
 <20261129111056.11124-3-kerneljasonxing@gmail.com>
 <87tskyyu3b.fsf@all.your.base.are.belong.to.us>
 <CAL+tcoDPcWeawPzgRpKepGLa5d8-CXtPRkKED4-yUXTzHKtvkw@mail.gmail.com>
Date: Tue, 01 Dec 2026 08:23:07 +0100
Message-ID: <87ik1dzcpw.fsf@all.your.base.are.belong.to.us>
X-Mailing-List: bpf@vger.kernel.org
List-Id: <bpf.vger.kernel.org>
List-Post: <mailto:bpf@vger.kernel.org>
List-Help: <mailto:bpf+help@vger.kernel.org>
List-Subscribe: <mailto:bpf+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:bpf+unsubscribe@vger.kernel.org>
List-Owner: <mailto:bpf+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable

Jason Xing <kerneljasonxing@gmail.com> writes:

> On Tue, Dec 1, 2026 at 3:53=E2=80=AFAM Bj=C3=B6rn T=C3=B6pel <bjorn@kerne=
l.org> wrote:
> ...
>> > +     skb->protocol =3D eth->h_proto;
>> > +     skb_set_network_header(skb, nhoff);
>> > +     skb_set_transport_header(skb, skb_checksum_start_offset(skb));
>>
>> I think you can drop skb_set_transport_header(). The core does it in
>> validate_xmit_skb().
>
> Actually, no. validate_xmit_skb() calls
> netif_skb_features()->ice_features_check()->skb_network_header_len()
> (which uses transport_header to compute) first, then
> skb_set_transport_header(). So if we remove this one, ICE driver will
> run into trouble.

Ah! Got it, sorry for the noise!

Bj=C3=B6rn

