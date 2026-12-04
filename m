Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=74.125.82.52
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796409500;
	b=ptdidIhnUKAteoqTmBsXCuIoJaliD6FTXtHPblx5vuJ0WpP+kOIYfvYzaFnPfcJwSO8G
	 MdFLrsNqFgg3CfZgvhMlqfPZcqmRvxaSXT2gTC1DXzE8USzFsMsWdoa/Hk/F4joW9h1vq
	 90Zh1WquQp+DtnD8uaC8pZ1FQrP56puipQbF6Eddf4i2EFK6uBHepo8McthZ6POXwCI9Q
	 oPBl9bJUi8gHsAbTQLevJY9rxZ7kDT+UGX9FbJ0tc2adAFf4TBqU35hn74ghLfQkeBqdL
	 mFpmnMMfaMk0wOVcC1fLaJ+8tFZOUGUuAnNxCcRnqX76gaTlsHHSmJvm8OM2Rw53GoQ==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796409500;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=OlT6szo4XzpAjUZc6TfXMPlKkDWhqvS7WLHTvuzJiaU=;
	b=RPEP7KwpSA3sCgdM4PcbSYEgg9vNh48oJzDvLg2bwufPFtHcMGyv4Fe9KNp1+Ie1jtsT
	 Ne8HketrkBzyLMQv7g5PoiboMWXZCUqWxVz6GvN+C1NBhHJkoJiM0E229ThsAkxVntnxF
	 EhkB0WlBgcXe6axAstsqrg5YHOJQ89FKjHwDQ2swKsWhqee4X7htbELCNGU4HLo8xpu0Y
	 XWt4uefJak1MpBt5jKbiAwRJu6gNdrzIG/IPUZ0kIRnuK1pviJ89tAh0fUwwHT5bPvaqV
	 IxQsEQpHacaMTiSF8CcQyx7pOde95jvRUhp+NrygO8W4kbVqP1LiLp7bTGD3al92OMQ==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=google.com;
	spf=pass smtp.mailfrom=google.com;
	dkim=pass header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=ZXOFNuqZ;
	arc=pass header.oldest-pass=0 smtp.remote-ip=74.125.82.52
Received: from mail-dl1-f52.google.com (mail-dl1-f52.google.com [74.125.82.52])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 658CD606A32C
	for <bpf@vger.kernel.org>; Fri,  4 Dec 2026 18:38:19 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 658CD606A32C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=google.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=ZXOFNuqZ
Received: by mail-dl1-f52.google.com with SMTP id a92af1059eb24-194d0c31715so520c88.0
        for <bpf@vger.kernel.org>; Fri, 04 Dec 2026 10:38:19 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796409498; cv=none;
        d=google.com; s=arc-20260327;
        b=TPi7+CjihzdJojxi7DTe9b/LVl7SqITMJEshES8YTOnaPU9WowKezAuXEhyLWduLng
         tgLhnaQZjXNA3rrNgnAECZPKsloyHj3eH216SChEKelTu92fRBWwQGreTgnshG0AjAJ8
         f+sUvSlJzZsyN6/9SH7IQJuWyqwu8ZOhnej5ewQ41dTeczZkQX0Alwi1iNYz4gEHZv2z
         zA7Sq9yFmY+tPhKFruwNjeWYmP/UgEPlUlBPQGV5sIZMzSaKR294B5E1b66obZKKcnBx
         /JS6eLgLuvQuJBAWgqr8ba5en0iwZZvZS8PvOY2OdskVby8eSd8WVeqWt/stlWWuNMLj
         cQRw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=OlT6szo4XzpAjUZc6TfXMPlKkDWhqvS7WLHTvuzJiaU=;
        fh=XjDgRThFc4UKGjUfoNyTnnt2Koy8x8fK++57tStBTSk=;
        b=fgGhPpB3u8WprXueI8m6ndiE2nmBHoa+zKVS7C1iGkVjRHk2gWNFnIZAPx6hwrRqq5
         cfYILYy6zfmwh96ALzf8oFgj8TD6ENCpMn/rRMj9u+NsfqXFBiccD420lqvF0p1W2n3r
         ByaDgMWzXCVYaWrDncdTrklG1vfe+86jP1FfE9MQzh96o26AjuKIv40dDGFRS8lP6nhA
         ph2eGEpPATraOHNw6WjUnm1k9sQbNHfEO6NWZAQeDIhtKSgWAn88qp7TR0FmkSpS5kgj
         pBrM9IIiorT6o6w9zWiDkJ4ALGZkFXp7cpev9k9CpEn0QKGbOWf679SO6d3P5B154ARv
         o5zg==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1796409498; x=1797014298; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=OlT6szo4XzpAjUZc6TfXMPlKkDWhqvS7WLHTvuzJiaU=;
        b=ZXOFNuqZ1Cs44daow3oW2M1/bnLuc9UpG8vGhx+sPUg2h5ICFBJZ5kNjbVLvauOypM
         OswzWNfA6jWM5iD4qNlxP09wg2FR5NKMcaNdKln5cQh65kgMDEu+ERjB6+HKkS2/GZeh
         /3Y0aEdN/Ua9MWodp1uSec3fmBDntx6KE7spd6XYRItzI1gDA3JjIc5af1GzQbj/XluL
         GM4T3+d29Gm7zX7UWiLJ9wxGeMzDjfNblioZAU/ZS595SAvzc0pKSI8M0Txxn6ObMdg4
         kwRDHwK144e8S/t9N2gKlo69SOjDj8F87b/LM2oYReCzEwtIW/uJT6sJQ5MfjxmcOBJ/
         60SA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796409498; x=1797014298;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=OlT6szo4XzpAjUZc6TfXMPlKkDWhqvS7WLHTvuzJiaU=;
        b=N+AgNvFIC6jis4qvgnYukXilXI+4gq8GqRz9sag3ZnX1gZuTF82+xCxbF00YWT3apo
         Kz4tnKt1KnDRn8/IqAEA0/O/l6cV2CQ2rp0i4YjSdNopXDQt1zFxcsUFvJNCk8m7TL8O
         GhvxWCqsSPipj9m1xYype2+U2+rTiApaKjw5zSmoJ9qpGB6LAjISfOIISq7Z1xODFVNL
         XHMAkmqQtLYA4Z1f3lmfMs87vEuOZGNJfjrrzPhIZRgPHCpxKa9/ur8Ozg9izkaOLc1c
         M6BS9fCFHAJb8ezJQoPDYrlhwFRKpguBcNcLCz2NM/zXMuNgXVf7L7Gif81N2BqIcaDb
         398w==
X-Forwarded-Encrypted: i=1; AL+hErGcbU3oa1DPhntSgET9qh5g6CLboceYHKwkp69st8O9Gu6RyzbUkzo1JIWghnqnYsu2tGg=@vger.kernel.org
X-Gm-Message-State: APuU4Z8r+fXMKgzwtG0ly1MIzP1Re+CGFdMGXDYDLYCyJXBCue7FBmo6
	CeqK3dDvWX03Kfa8R3/Xhh8WYeBCg+kd5iZGOa+JaJsaJIeq49esUK9ZkxlTv1Yact7QVS3dY4s
	UJe6i03Wbo4b2GynmHCSMETwDtYSLU5E49A+TdFv7
X-Gm-Gg: AZFdTZeDXsSdAEYf3GrajQ45S9aDcbWEHoMSb0cfJ44SMVvMq8NruFByh1OzKP8JJFX
	y99KlwPAXdvORRiCbjugRYMiIGjJbbdO7Id7mqbDOcqrk2DrxtY9K6h0k2a8yW0Z4nsU/HHLnVl
	VzZwRn+eEFptZfZw24qfdlNdP9Y57h+9zwwiIXyjncsvkpZhwTBYpUp6IsQL/onpX9j8U/4HMfC
	7TBaUzfISjIeFTL6StDZF9lrh9UijhlpqngZKHMy943E+DHg9KhQlScwaJdKjpTGUteQIflCrxc
	8msJo3j1haWMrP9ExxLyOc3CTzvnbN8KDbnqNN21rz10rRgT1F0M2Mi0skKKMgwQJ6rODzXIWYb
	KCZjHSCfQxRVhNaAtT4OWbw2g6A3x40Vzajs075xWC6Ac8wIo3jwtLiBaZM/anHWba10cmC4/PE
	PahOUFlzBukxnKbyOM+s8u2w2LFyBMgfZWQmwtSCw+CEOcJTc=
X-Received: by 2002:a05:701a:c9d4:10b0:1b5:d73e:afbb with SMTP id
 a92af1059eb24-1b5deedb700mr31225c88.6.1796409497609; Fri, 04 Dec 2026
 10:38:17 -0800 (PST)
X-Mailing-List: bpf@vger.kernel.org
List-Id: <bpf.vger.kernel.org>
List-Post: <mailto:bpf@vger.kernel.org>
List-Help: <mailto:bpf+help@vger.kernel.org>
List-Subscribe: <mailto:bpf+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:bpf+unsubscribe@vger.kernel.org>
List-Owner: <mailto:bpf+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <cover.1796329894.git.tavip@google.com> <26a527b0c0dc802b38a8a25081a101b4e3263841.1796329894.git.tavip@google.com>
In-Reply-To: <26a527b0c0dc802b38a8a25081a101b4e3263841.1796329894.git.tavip@google.com>
From: Mina Almasry <almasrymina@google.com>
Date: Fri, 4 Dec 2026 10:38:01 -0800
X-Gm-Features: Aa3M54p0N9FGbPiI3WdvAvbeY6nHyopToFd4AWzgulBlW-_uNbEnncyyWJI3758
Message-ID: <CAHS8izPw=qOtHNvWQAA=2KwmaB97y4VmKhcMmyrr_3-hCA9=4A@mail.gmail.com>
Subject: Re: [PATCH net 03/10] inet: frag: reject fragments with mixed
 readability in reassembly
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
> A reassembled skb keeps the head fragment's unreadable bit while chaining
> subsequent fragments onto frag_list. Upper-layer socket receive paths
> dispatch based on skb_frags_readable() of the head skb (for example,
> tcp_recvmsg_locked() routes to skb_copy_datagram_msg() vs.
> tcp_recvmsg_dmabuf()), and require uniform readability across all
> frag_list entries. Mixing readable and unreadable fragments in the same
> reassembly queue (for example, when fragments split across a devmem queue
> and a normal queue, or when a size-threshold spill places only larger
> fragments in unreadable netmem) produces a mixed-readability reassembled
> skb that fails on delivery with -EFAULT or -ENODEV.
>
> Reject a fragment in inet_frag_queue_insert() when its readability
> differs from the fragments already in the queue, mirroring
> IPFRAG_MIXED_SECPATH, while continuing to allow uniformly unreadable
> fragments to reassemble. Also propagate head->unreadable to the wrapper
> skb allocated by inet_frag_reasm_prepare() when the first fragment
> already carries a frag_list.
>
> This issue was found by code inspection while developing per-socket
> devmem RX and reproduced and verified with the accompanying net_test
> KUnit tests.
>
> Fixes: 65249feb6b3d ("net: add support for skbs with unreadable frags")
> Assisted-by: LLM
> Signed-off-by: Octavian Purdila <tavip@google.com>
> ---
>  include/net/inet_frag.h  |  1 +
>  net/ipv4/inet_fragment.c | 13 ++++++++++---
>  2 files changed, 11 insertions(+), 3 deletions(-)
>
> diff --git a/include/net/inet_frag.h b/include/net/inet_frag.h
> index c1fb419a9cf03..668cb042b36b3 100644
> --- a/include/net/inet_frag.h
> +++ b/include/net/inet_frag.h
> @@ -175,6 +175,7 @@ extern const u8 ip_frag_ecn_table[16];
>  #define IPFRAG_OVERLAP 2
>  #define IPFRAG_MIXED_SECPATH   3
>  #define IPFRAG_TOOBIG  4
> +#define IPFRAG_MIXED_READABILITY       5
>
>  /* Max sum of the truesize of fragments in a queue. This keeps the sums
>   * done in inet_frag_reasm_prepare() and inet_frag_reasm_finish() well
> diff --git a/net/ipv4/inet_fragment.c b/net/ipv4/inet_fragment.c
> index f330d0a398233..caf07cf1a411c 100644
> --- a/net/ipv4/inet_fragment.c
> +++ b/net/ipv4/inet_fragment.c
> @@ -444,9 +444,15 @@ int inet_frag_queue_insert(struct inet_frag_queue *q=
, struct sk_buff *skb,
>  {
>         struct sk_buff *last =3D q->fragments_tail;
>
> -       /* The reassembled skb keeps the first fragment's secpath. */
> -       if (last && !secpath_equal(last, skb))
> -               return IPFRAG_MIXED_SECPATH;
> +       /* The reassembled skb keeps the first fragment's secpath and
> +        * readability state.
> +        */
> +       if (last) {
> +               if (!secpath_equal(last, skb))
> +                       return IPFRAG_MIXED_SECPATH;
> +               if (skb_frags_readable(last) !=3D skb_frags_readable(skb)=
)
> +                       return IPFRAG_MIXED_READABILITY;
> +       }
>

I think this regresses io_uring zcrx for fragmented TCP datagrams?
Unlike tcp_recvmsg_locked() / tcp_recvmsg_dmabuf(), io_zcrx_recv_skb()
-> io_zcrx_recv_frag() actually handles readability per-frag (it falls
back to io_zcrx_copy_frag() when !skb_frag_is_net_iov(frag)) and walks
frag_list recursively. I don't think we want to regress that.

--=20
Thanks,
Mina
