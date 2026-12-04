Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.208.52
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796409992;
	b=R443IAaP/s6wbxEry+7db+sKaOijuqJaX0AE2Po6t6M84CYW/snUADFxQTQFxg8jb2vW
	 qDHnQTNWhZdlZwxALvEk12zapOdHQbEukKXso1Ty0+lrSoPqreMvA99XNyYr2qkd/sln+
	 efRYNju/orWf05N/LCw8CxB2YOyU7xYOlypDb5N+jq0TPoHa2bzAKLXsmo+RqcFXBv/Y6
	 6Oj3cbTiMpbtX3cPh987fW+KM1dciUkOqrYGYh5glHucN+FZ8gvFKszQsOHnFIc7Sv6jb
	 ndkfJWtEuA3Jgpb3b3EEj4qtkGW3eOZuLVkyZlI4S+hr8LjVNIQ1arbwXeVVwN/xSYQ==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796409992;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=eZ5EOuLqPcVXGRsrsWeAHj8XX+HKpe8p8vuXXw+uvOI=;
	b=dlXoCljtmeUgfBP65XK4iJsp8k30RwNCcEDaKP9cutNMhgWrszJ9hbYW7r09ydS2+48A
	 +6XArj1TQaFGpji89SG+en4PZEQl4uhLmIGTh2Gr7ItiSu1911LDdI0rjUho79cR0uvBp
	 1UYYvc8/4UwE0PGySvTMWNOqLZWeTKtMR7P1zaWDo5RW7a+cwQXID03zbpBCHc/7y0fgS
	 u3+k/YFSRVouHFZlttD2bADEtPsGsOW7m9+1c2DkXId3yyedSVYOwVvqtNORSduky1OOC
	 HckD9YgWCWFkx3378FewQlwgYV1Jnw+3tzfunDTM1hywp4sgW8h20pWwxwI14KB3XRA==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=google.com;
	spf=pass smtp.mailfrom=google.com;
	dkim=pass header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=RhGYelUT;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.208.52
Received: from mail-ed1-f52.google.com (mail-ed1-f52.google.com [209.85.208.52])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E10B9606A322
	for <bpf@vger.kernel.org>; Fri,  4 Dec 2026 18:46:31 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org E10B9606A322
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=google.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=RhGYelUT
Received: by mail-ed1-f52.google.com with SMTP id 4fb4d7f45d1cf-6ba2bd43dd8so794a12.1
        for <bpf@vger.kernel.org>; Fri, 04 Dec 2026 10:46:31 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796409990; cv=none;
        d=google.com; s=arc-20260327;
        b=b5XgT4JXOvLZGFQhh0ZGph4M9K/9iU4wuUUT6rVnESNEmpX5AEeXkGlnwUA2NHNABs
         y7u24ov2G3dcPp6QqL09bJi8lVSNr0j52XdXqCEq4RP7nr+FV/jtzwdafPVuYmEdYLE3
         qagG78suUh42N6y3i0onfkw3fQ0TugwfX1v6VS3UuFoAEUQoT/8HDlXBD3qdLMWq1ycA
         igpUhcqv8zOxZlq3s9NU0oCAAeSiH0gVUe1yuTwtw7VYYVAgoI3vjyncgKhxGOTrfTir
         iPs9N0wc0sWqkJ13HOS8HXLcSnMtNiWAXrI6PY9qvZlD/TKC/LBck3/E8yKQ3DcFGEKx
         hGtg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=eZ5EOuLqPcVXGRsrsWeAHj8XX+HKpe8p8vuXXw+uvOI=;
        fh=9jyICHbu5d1CzD7F1KCaAo5DYGXsO1+PPlUV9zfE+9w=;
        b=YRadnZLq+iCkhZZ2alFjDK4KEAQq/ky8+qw1UtrnCXUJYAYPtusu/wzP44cpTSuWeL
         W25BveS/CopLhm6QnsuNgOtqk2VfuOq6mAeGIDj7xbNRnskg2jA+naUJqGauc8V5NVPz
         zci0z4oP9AFat1gngc5V6xAamaBC3EdBtUXm+KWk4PwxMcmXyfyLa7ffqJjSvl7ZxTlV
         sMLDyu/QkpWC84ET3KT0tuqt4BAIGw9R2if+k49bpyR4dHRyPnWisJp3Tg3Q/HntTxxe
         iAXYx6pevFOZWXDw0xRBThN2wP8mH1knBtOpd9k7IiyIKia/xqmZK4GQnd4jzgxwYZiM
         RWIQ==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1796409990; x=1797014790; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=eZ5EOuLqPcVXGRsrsWeAHj8XX+HKpe8p8vuXXw+uvOI=;
        b=RhGYelUTxgdXniEPNWhATBIu/Oflf16xakRkVyoSNu+Bm2kFjWlAd//e50Ji6tMvDt
         MIsOO8nA836CC9XiwrjV8bdyae3+3Z/mIucBKYsTl/FzJqBX7MbQuD7SWYDRfS1majMp
         XvEVibDJ+7L7aFIM5sMMpTXR6/SLapccXp5LtcBFnGOwaYxTH15ynWC5ql1Y9eX5ZeKQ
         OfH/ZbGXj5yxbDvhBb2dsJUZz9CCSVeC7g7r/pU8xK5p5a3CTy41QDSQmayWNmnHaPYP
         SEz8U6siKFqvxJli0arCKaO7UonAYbDOEBYt8gyDzMPdGc4QGtR/vZrYJ3/112rEW9Co
         quWA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796409990; x=1797014790;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=eZ5EOuLqPcVXGRsrsWeAHj8XX+HKpe8p8vuXXw+uvOI=;
        b=H+nWVI1nBbFoXGZeXmgqYCottm7ecLxbzyucxp2nDWMj1M7entIBpH+pPc7/w86Nj6
         /oy8dfC9VgTeq/vykhZffRV+xJs0fuF0oOL/qADJlUeUlqm/X3eF88f7zrfK74CryUHJ
         EJdVABV2o6IaZDd7/j612p2FN/tnia/qsL5a8e5pLuSGdlnSoQmUuLyImZx6mWnMhCa+
         W6drvAqOzubbd5WlNf2eCMr0faCtCtB+SpHi6mRkeTbJGDKj5w0UsoYwA6KpEKTkxWxE
         Aapgk4uH5Gm2rblOKmi2jeFDV+lJaPwtg9eEfvpw414QJ0aj88ic8dh+Om2O/U5h6WTd
         21ug==
X-Forwarded-Encrypted: i=1; AL+hErFIuslEq9VNGMfbxOJsE3nTn9mz8gAcWIrS7tvdHuRVf+/3tk08CbQV7ntqo+5U5wwwAmw=@vger.kernel.org
X-Gm-Message-State: APuU4Z+SOf0MdAt0UXEvPqNZIR7SfcreUIHGu7gWc6/TOLlMW+N+1TxK
	6t6brLXwQs3vEximw6VDW5/mudWRg1HaY1uYCXWLHdBjmXSJkHPnc5KrlLFrmgQxg/UZRIMwr+E
	/0pWvb/Yi9JD7fRERJj1IUtAxFnTxZDJHNU2A4pO2
X-Gm-Gg: AZFdTZd72wZ1XoZVVcr46Ez9j4gRH3FF6WWo1TZYuroJaWPeS2JgcpxtPlK9H4T2HUx
	LWhsvHuINvMXfpqkFVhRD/Uu5ls+146qar3mAVU9ZKO/+iZaNUU1F+zsHGUqjP8TKeDqEqt6gBs
	+1GDZYf+5Z8Amh5W9cyoOSmbhLefEjIPPf8pPdAe8ae/2WSHEgKKYEz36dy5AoeCiR0G89cTf7w
	/+GwFXkbabbALbYIRVOaJelBFc5hSJD5oRG4tSdyhK43NxlCroVldmX+0KRRCMZDejsDcvO0QAT
	v8mF7tReuek3AFp+3tSeUBOJA8atxp3+cQpoKAWZeYLSMk774MxCHra+ruYOtEoCx5jhSJL4OHF
	04E88MNVdThaUOkP/Sb/JaDYZNnPNJBl3GqM1E+pP6zQFv6sx2YASHVyMIXQhSjv4vfYZ8tsYMs
	OTIlVlfQcppTfZ+PILkiLX2VIe0rAL3285wwJkk1n8HR8hEI7t
X-Received: by 2002:a05:6402:3719:b0:6bc:c275:3deb with SMTP id
 4fb4d7f45d1cf-6bcd86074c0mr7239a12.33.1796409989908; Fri, 04 Dec 2026
 10:46:29 -0800 (PST)
X-Mailing-List: bpf@vger.kernel.org
List-Id: <bpf.vger.kernel.org>
List-Post: <mailto:bpf@vger.kernel.org>
List-Help: <mailto:bpf+help@vger.kernel.org>
List-Subscribe: <mailto:bpf+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:bpf+unsubscribe@vger.kernel.org>
List-Owner: <mailto:bpf+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <cover.1796329894.git.tavip@google.com> <961d3d81ff49e8dd5829a298c8d3a1a11a1e9bfc.1796329894.git.tavip@google.com>
In-Reply-To: <961d3d81ff49e8dd5829a298c8d3a1a11a1e9bfc.1796329894.git.tavip@google.com>
From: Mina Almasry <almasrymina@google.com>
Date: Fri, 4 Dec 2026 10:46:18 -0800
X-Gm-Features: Aa3M54rS5U2OsApBrpiPqS2bAfpLk5LEy0wLJJ9MT66xySnc-MNjIBn9s4C1owg
Message-ID: <CAHS8izM6YdE_MTnhE+hp4e97KQozi2sZ5q5zUSpgcPxzkyeR1w@mail.gmail.com>
Subject: Re: [PATCH net 06/10] tcp: reject unreadable skbs on TCP-MD5 and TCP-AO
To: Octavian Purdila <tavip@google.com>
Cc: netdev@vger.kernel.org, "David S. Miller" <davem@davemloft.net>, 
	Eric Dumazet <edumazet@kernel.org>, Jakub Kicinski <kuba@kernel.org>, Paolo Abeni <pabeni@redhat.com>, 
	Willem de Bruijn <willemb@google.com>, Simon Horman <horms@kernel.org>, 
	Andrew Lunn <andrew+netdev@lunn.ch>, Neal Cardwell <ncardwell@google.com>, 
	Kuniyuki Iwashima <kuniyu@google.com>, David Ahern <dsahern@kernel.org>, Ido Schimmel <idosch@nvidia.com>, 
	John Fastabend <john.fastabend@gmail.com>, Jakub Sitnicki <jakub@cloudflare.com>, 
	Jiayuan Chen <jiayuan.chen@linux.dev>, Sabrina Dubroca <sd@queasysnail.net>, 
	Shuah Khan <shuah@kernel.org>, Stanislav Fomichev <sdf@fomichev.me>, Kaiyuan Zhang <kaiyuanz@google.com>, 
	Ilias Apalodimas <ilias.apalodimas@linaro.org>, Jesper Dangaard Brouer <hawk@kernel.org>, 
	Matteo Croce <mcroce@microsoft.com>, Herbert Xu <herbert@gondor.apana.org.au>, 
	Edward Cree <ecree.xilinx@gmail.com>, bpf@vger.kernel.org, 
	linux-kselftest@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

On Thu, Dec 3, 2026 at 1:09=E2=80=AFPM Octavian Purdila <tavip@google.com> =
wrote:
>
> Software TCP-MD5 and TCP-AO compute packet digests on the CPU by mapping
> skb fragments via skb_frag_foreach_page() and kmap_local_page(), which
> dereferences NULL page pointers on unreadable net_iov fragments on both
> receive and transmit. In addition, tcp_ao_verify_hash() ignored
> tcp_ao_hash_skb() errors and compared the incoming option against a
> zeroed buffer.
>
> Fail signature payload hashing with -EFAULT on unreadable skbs and
> check hash helper errors across TCP-MD5 and TCP-AO receive and reset
> paths. On transmit, disallow devmem sends in tcp_sendmsg_locked() when
> TCP-MD5 or TCP-AO is active on the socket, reject enabling TCP-MD5 or
> TCP-AO keys while unreadable skbs are queued on the write or retransmit
> queues, and keep a defensive guard in __tcp_transmit_skb().
>
> This issue was found by code inspection while developing per-socket
> devmem RX and reproduced and verified with the accompanying devmem.py
> selftests.
>
> Fixes: 65249feb6b3d ("net: add support for skbs with unreadable frags")
> Fixes: bd61848900bf ("net: devmem: Implement TX path")
> Assisted-by: LLM
> Signed-off-by: Octavian Purdila <tavip@google.com>

This patch is too complicated for human review for me tbh. I would say
drop it and post it by itself in its own patch (or even series, yikes
this is complicated).

Or maybe a higher expert than me would be able to review this.

My LLM is pointing to many issues:

```
Wait, there is a TOCTOU race here that lets unreadable devmem skbs still
end up queued on an MD5/AO socket:

tcp_sendmsg_locked() only runs this check once before the send loop.
Inside the loop, wait_for_space calls sk_stream_wait_memory(), which
drops and re-acquires the socket lock. If no unreadable skb is queued
yet during that sleep (e.g. the send buffer held only earlier readable
data, or all prior devmem skbs were ACKed and freed while we slept), a
concurrent setsockopt(TCP_MD5SIG) (or TCP_REPAIR + TCP_AO_ADD_KEY) sees
tcp_tx_has_unreadable_skb(sk) =3D=3D false and installs the key. When
sendmsg wakes up, it loops around and queues new unreadable devmem skbs
without rechecking tcp_get_current_key().

A second path doesn't even go through tcp_md5_do_add():
tcp_v4_md5_lookup() derives l3index from addr_sk->sk_bound_dev_if, so
SO_BINDTODEVICE on an established socket can activate a pre-existing
IFINDEX-scoped MD5 key after devmem skbs are already queued.

And once an unreadable skb is queued on an MD5/AO socket, two bad things
happen:

1. On the normal xmit path, __tcp_transmit_skb() returns -EOPNOTSUPP,
which tcp_write_xmit() treats like a transient error (just `break;`).
sendmsg() already reported success for those bytes, so the unreadable
skb sits stuck at the head of sk_write_queue and stalls the connection
until timeout (or forever if ACKs keep resetting probe0).

2. Worse, on current `net` (90ae4042bd9f), if MTU probing runs
(tcp_mtu_probing=3D2, or =3D1 after blackhole), tcp_clone_payload() copies
net_iov frags from the devmem skbs (which have skb_headlen =3D=3D 0) into
the freshly allocated probe skb via skb_frag_page_copy() WITHOUT setting
to->unreadable =3D 1. (My tcp_clone_payload() unreadable fix hasn't hit
`net` yet.) That probe skb then has unreadable =3D=3D 0 with net_iov frags,
so it bypasses BOTH the __tcp_transmit_skb() guard AND the
skb_frags_readable() check in tcp_md5_hash_skb_data() /
tcp_ao_hash_skb_data(), and crashes with a NULL page dereference in
skb_frag_foreach_page() / kmap_local_page().

Rechecking tcp_get_current_key() after sk_stream_wait_memory() (or on
new devmem segment allocation) closes the sendmsg race, and checking
skb_frag_is_net_iov(f) in the hashers (or fixing tcp_clone_payload()
here / as a prereq) closes the probe bypass.
```
--=20
Thanks,
Mina
