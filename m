Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.208.48
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796419548;
	b=jvB7+iA28NTRMzerU8R0J4QirVfxC58MrFMUkSMiEO0J2R0DKnQ5Zy/jOftb9W+iyUYV
	 znpJsD3uTuZz7yCJb6VYGsb+rGWSqLfDc0eYw+5yRi0FkXjLr9cVEb+1w0hcKXjUMxNSC
	 cZNxzQ/MToFbY0wseaNs8zrMwPk27j2JW66jTsxs6Jls/WIk3d1OhgxpbJDGoP+63cEW5
	 zCs9m7igr20X2VqhDLfoJwMm8jahECBMIunkeMr3kWqAdKFFMW0w3pTwv1Vhv/KSEwESL
	 3Cw5UJgJGbbTLYRzcjDdubPlDcnifpRvMAPRL/WtRnq+4ln23e8ahWGEaYHfEJw10PA==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796419548;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=ZJV2n2CSVExb1IVC6iLI12yitOyXSHVbugedT+5yDFA=;
	b=ngImHAg9wHFmCUAOr2hTn4mcahYtmh0MAKioWLHipOHA8LhHBx90fRRHWA58w7hlsJwE
	 0eGKu/SqO69bcjD90rf4DJlt7+XGGZ9AHFmbPaXQ5U+ed+O+dSP8L12i1CE4dZqSrnUqZ
	 FHguUemoZN9ZGi3OXHWLJ0tqCs9N8jDaX6eVD4fSeiAl68fPgtOXjnxKnq++0ozl1DxbJ
	 xajBNF/wnOQ1AzsWX7JK4ADytDJ0ULYbv6VUih9AeUXNX3/SLvPk/KTziZqvl/MO26xfj
	 w3BmtE5zLNq/Ca3YRYdreNGkgIRbGhdtcbx/UX7F4xHmoGUhNDA82QgOzLIUzM2drrQ==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=google.com;
	spf=pass smtp.mailfrom=google.com;
	dkim=pass header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=AnuNTocF;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.208.48
Received: from mail-ed1-f48.google.com (mail-ed1-f48.google.com [209.85.208.48])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A4E35606A32C
	for <bpf@vger.kernel.org>; Fri,  4 Dec 2026 21:25:47 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org A4E35606A32C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=google.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=AnuNTocF
Received: by mail-ed1-f48.google.com with SMTP id 4fb4d7f45d1cf-6b869ea8224so3230a12.0
        for <bpf@vger.kernel.org>; Fri, 04 Dec 2026 13:25:47 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796419546; cv=none;
        d=google.com; s=arc-20260327;
        b=pS5uR1kc/dqkLtAm6WYJC9jyjXvObEITZQgconC2+Fh/+hpJWxJzpsR4421W8rLsUV
         Kymfs80RLorS+9TLLFQ75IRTo4HVfGTlL4mW36CH3CMHAWTSgudvsgLEsiD56cnXrLxw
         6McueCW4s8POYZbVvRgd5qofUIoQBW/z2Cz8rRK4aDJUsMT0VxDuJ4yl9k1e4jLtxGGG
         mnm1YRizV5QF4QOt4CQNp6r2F1N9QO3lrRJjpcjWgVnQLy+dudkFQGlO0z/fBKVqhsOk
         34u2x/ZDSaINaLSvVLHCzj9aYnhEvqZmS+KmatCg+yho9X/uh4F6o3cvc/MBUlJHelBB
         CXRQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=ZJV2n2CSVExb1IVC6iLI12yitOyXSHVbugedT+5yDFA=;
        fh=5d7KkOJenJWcFh1l0i/4H50gRBeyL5hxLC+IB2mRpRE=;
        b=k+8VtGqdVITH7jqv2PK5K/TBotFoPJToC6btL3IlCuVYSnPR/EcxKe9CX0IfAUkHvb
         87NcPXx5q85WbHmy9axNdqXZiKX2oGw85EoSYNsZTJQc8OAyT+DBWB7JvY2cQyfwyDMe
         LMOtaqTzCfjkEJueejylgRHMu/rdtxctd3y9UkK5mNCD7WpT7k8RIMikIcdP6PS3Pht/
         UFePLLegdZtnEvEXI75tZxELRMdLCwfDWJQxTNts3iUplFqv681DRObS1OHZ1euwENiB
         7ifpwQzUOZXASfrzggNfLkZTmsZDQ6xEUXEcVXbPZFt5lvv5HBlh9CiFHZv285gy1afy
         Pe1A==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1796419546; x=1797024346; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=ZJV2n2CSVExb1IVC6iLI12yitOyXSHVbugedT+5yDFA=;
        b=AnuNTocFtIit4eL45+wOcbn4LUFgu6i2gFthlZcTs73etJrvlotw/OX02Rc9LBwGIT
         XoeeDEX72m8PL32rgThuhYsvLfiyJnpTYSOcyIgmbATXsgbSDn8gGA1Y00e1hGp3sgen
         tW0PtNV8wv9u/shKU9rnrnr/PWqIhLJGZv+ZBSPHBTK02KL3vw9z4G3wVx1tWexMqPbZ
         Ddki5K8RvOdVW03MXNcCM1hIjCEg7xu5CZNGewCXgKWMACkPLtUicZG3V90D8h1v9eYL
         Bzv4WWKHYkHlAMwGqbevbKIuoPzSkB++Nt15n0Uam05SLYC24+EndRQzVmQ+STsAwV0m
         qeiw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796419546; x=1797024346;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=ZJV2n2CSVExb1IVC6iLI12yitOyXSHVbugedT+5yDFA=;
        b=Iu4z2rBcfW6V7R5UPmOBqZUZ0wGcC8xiwshZOWNQBW/OdDeB+/hdGwluYlYXIx5Oay
         H+Jk1Z0BGNcgETRQEr92nCB0PXCjTwBrnb8zJzoKjPToHpC6jdrTBmpzw7v35LKxKGyP
         TR6ypZsMOMaybuhh0F+zY7OIEBzKl/9Gl+3fCvMpYojRrZl6L50XR0bxTf5v+WQyUFnI
         tPfA9Ngv0ACY/ggSdo/SEiFD+FIqs+SYr0mmhPVGTZvFOdDttLqQzl2B+M1fWTkg7VgM
         e9RhVbIWcwz064wr0CrPwvUS34iUKUHisdzzcaa4Me2RFyEKgPRftQKwZKYvwNcmR8/u
         Uiqg==
X-Forwarded-Encrypted: i=1; AL+hErHbRDP8DgEVDMObMaa/QReVSVsLR/3xH5SZAhNXZoSrGE8Fb17aB68E7o2T7xNp4loOkmY=@vger.kernel.org
X-Gm-Message-State: AB4q+uGW5R9/BvnyyRZxxWT6bo3NQdetBogEroh73QHD48whHGD7AU+3
	tyc1XN2IT2XY7ILAED5sW4/ynNluxUrAffUWOVvNvHAvoqFCdMgFgwrO4ZuK3YIZYDIUC2SDvPb
	EOyvjVJblT3/FoiggKa9cIhxsQC7Suc/EhuYfzVwC
X-Gm-Gg: AZFdTZeGjfiqwNg5f45Z29DvfV0O0+W1B2a8hf10kCsqmprioIj9qOnZ8w9SPEr/IQS
	ZpWyykbNcI4pfZmmQtUbghX7R4/37aGJ7JZUu6DD2zAY4a5CK26S9BZ5oxpydXAcwIYWl8gDLUc
	CFuPQz2o5pmjo+bvPFLErXc9Yd/e17dXlgMrUGP8v7f1IOIa+ibTHu55xFI5oTHOXrrkTapwRRH
	1XjJDDaKUV7bwQhkbmtroh5efplFon9nHswMnqs93GxEcyN5FwQIJh3MUoe+jSG8WQs8ZBMFAfD
	p8h7gnWLCgxMwJct2swPiVFClifkjwYCcZKRvcxwiMpv3sJH9BxXppviB4l7vXgB05+ErMb6Dz+
	T/uZtxROOgw7WF/+RXUvd4JXODIQivPSfMPyx81MHOrH05n07MzNzyiUzSuI=
X-Received: by 2002:a05:6402:c745:b0:6b1:b3bd:1576 with SMTP id
 4fb4d7f45d1cf-6bcd92d392bmr10155a12.8.1796419545765; Fri, 04 Dec 2026
 13:25:45 -0800 (PST)
X-Mailing-List: bpf@vger.kernel.org
List-Id: <bpf.vger.kernel.org>
List-Post: <mailto:bpf@vger.kernel.org>
List-Help: <mailto:bpf+help@vger.kernel.org>
List-Subscribe: <mailto:bpf+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:bpf+unsubscribe@vger.kernel.org>
List-Owner: <mailto:bpf+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <cover.1796329894.git.tavip@google.com> <45de3e0b30489d345270cdc5c582218dc119cc31.1796329894.git.tavip@google.com>
 <CAHS8izP78r9EC8B0UQ3Q9gx=bZ3TEpget9Y8oyNdBeUQHvXYEg@mail.gmail.com>
In-Reply-To: <CAHS8izP78r9EC8B0UQ3Q9gx=bZ3TEpget9Y8oyNdBeUQHvXYEg@mail.gmail.com>
From: Octavian Purdila <tavip@google.com>
Date: Fri, 4 Dec 2026 13:25:34 -0800
X-Gm-Features: Aa3M54qfMZ8eIAQC6dFF93e3RZT0UBSy6CpudlVkCwQiQPsnhz8sNoOtSvTDstg
Message-ID: <CAGWr4cSdm-=eJxmsZ4wRtJooXWb8RneutEGro3YAu_1Aa_0TpQ@mail.gmail.com>
Subject: Re: [PATCH net 04/10] net: skbuff, skmsg, strparser: reject
 unreadable frags
To: Mina Almasry <almasrymina@google.com>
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

On Fri, Dec 4, 2026 at 10:59=E2=80=AFAM Mina Almasry <almasrymina@google.co=
m> wrote:
>
> On Thu, Dec 3, 2026 at 1:09=E2=80=AFPM Octavian Purdila <tavip@google.com=
> wrote:
> >
> > Scatterlist and sockmap/strparser consumers assume skb fragments are
>
> Is there a realistic path to get unreadable skbs in these code paths?
>
>

Not sure how realistic it is, but with standard queue-based devmem RX
(NETDEV_CMD_BIND_RX + flow steering) and a BPF sockmap program
attached to the receiving socket:
 - BPF_SK_SKB_VERDICT redirect panics in skb_splice_from_iter() via
__skb_send_sock()
 - BPF_SK_SKB_STREAM_PARSER (> MAX_MSG_FRAGS) livelocks
sk_psock_backlog() retrying skb_linearize().

Patch 8 covers the underlying helpers via KUnit, and I verified the
sockmap crash/livelock on netdevsim.


> --
> Thanks,
> Mina
