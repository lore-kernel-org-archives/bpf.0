Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.208.176
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796264937;
	b=xiu+oADjlGVV0iS8QPKKUbIVj0juw005hvJN+aTbID5E+TlIwnUEqXSs7MMYPqsPF2qv
	 QlRxzl7I1JpqwoScxmBkhBlPpG3mwDscR5Cgx18DPrPiBSba1gFqmGVB2LZZwLVPjcz6z
	 7XL4DY35l9KgaWi7F1gdT8Rj6p750IANdeOlR0emNfxa8E6RDhpw367H4dJolFhxy+Qh0
	 DCJdXS6bMR/OIZttkocwZXgB1nQC1HANQnueOdInrvybPO6ehkn3800eeKX0w2AOhiKAu
	 EfbxlERQ4a+vvHqzOX/ZDq2Rqim+bga+ff7UD6pJdNUdNF/cvduS3svf6mwHa7tO9pA==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796264937;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=JS897tHbmdAjPpl99rc6ZGT+NM23HyEUaIfhBb6P8I4=;
	b=3NNj/z/Mc13P883JI/0VE8OWfdMn5QtUg3m1k4uahi1Fu37wpRrwdRxBSGVpuk9LQmc1
	 dxUrk2G0uomXzApM9bmThbAjANwr9ekTcsrC+H8TQobnCG1TP679KOMImfBZ0xn/qBd+W
	 zvttAXxvZQg+8I5MXONOBFQ/Mrzmrpd65Nk2Kvwq1fDoPqfQVhv9+QH2B9qaCLndVt8AZ
	 n3HEKzHy4tpZBWuLWIiamzc8q/+rfNvPi3KXBZJ8IZ2zzSJSezVoUNEyYhJ5oV3na30gT
	 3yUOcz6aI8KDl3L3Q/pFUv1iuGT+NGSoEaQAlcMxZrblp0LhdXMWWIg9R+T0TULr+Uw==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=google.com;
	spf=pass smtp.mailfrom=google.com;
	dkim=pass header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=MhFOB79j;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.208.176
Received: from mail-lj1-f176.google.com (mail-lj1-f176.google.com [209.85.208.176])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2AD08606A32F
	for <bpf@vger.kernel.org>; Thu,  3 Dec 2026 02:28:56 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 2AD08606A32F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=google.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=MhFOB79j
Received: by mail-lj1-f176.google.com with SMTP id 38308e7fff4ca-3acd239776cso121319721fa.0
        for <bpf@vger.kernel.org>; Wed, 02 Dec 2026 18:28:55 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796264934; cv=none;
        d=google.com; s=arc-20260327;
        b=XuOIw/xGk/YuYTzgR+slk3AYlJQuZWvv82jGy1k7RHRG8U3LKlM3XnsFg5FYMG+EIk
         Q0DMKonaoZdiwrsi1K++iHZa6YgcMj9BYUaHVtvXFnvtFc2SBAuLZCsDfHqrcCtes4Bn
         dSa7milfSNv16Oo//US74tnkrUIrw6sZAuF/rkqt/rkf0HJVpm9hwj+bwdHHMcJgJDh3
         idHG98XkJ+vDZ97nAgFTHGBeP1mwqVdw4l6YkTEdAnhqwIZo5Q39dQwJsZ7AZoA2i77X
         vpgXLYLHRcnoG1Nqq3GkOx3zw6xfaoA0bcZ/5tuNAKY2nendo0XqqyWG6uHQQNBKl8kP
         PUSQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=JS897tHbmdAjPpl99rc6ZGT+NM23HyEUaIfhBb6P8I4=;
        fh=TdLYR74s6/cSmHsRTrWG3hfFaydXj7/0tCJqbOj4+0w=;
        b=L6rHnw1SfdMGC9rXGydZRK77O0oR0BioA02NkH5OOpQ9FLDPygw/4FI4T/z0qYjCBp
         VC1ysYpK1Tmd6NlAl0wou5LSTZiJ5L8JOSyR7+9qhvcVh6qktk9muCYdityaOD6OCpg8
         n4hLPmCn5fQSZw2txhuUzT8ec6sv8GOAwQeeFsLHBtCKRb1sGKGxAMc6zBw1TKHq4yKs
         NPNnQVNEpHaPl5ecTUv2bhVIxFU136w69tysvRvmdYUlhEWE6+n5tpCUzQ/EG7kDvnuw
         Iromxdto3bbh1dkj6aItEX0mwOUNWJnd8AvjqcrLJay+zxkWkyBo8gjDh+2JcTqSmXNz
         WxSg==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1796264934; x=1796869734; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=JS897tHbmdAjPpl99rc6ZGT+NM23HyEUaIfhBb6P8I4=;
        b=MhFOB79jr7+ghzmIG/rAgjo3y44MoPMNJQVnlSEkgLD6u3h1zCxF++ktPMcHR0U+9m
         O7qhhSMLFJ4e9Nuz3Ebn15RdeDj+S8fVtVQEcNGr5xLx+btXuxXJ6W/mIYuHv2nt2gm8
         HYeTJw3JaZYm/0oQ0+gYMj+vbi4iW8NGtTQX/A9ZxXz46E3yY3t0542/8oYxGTPNHlIu
         DFeXSxSM1l6WUB/wXHNHZZRd22tg4xagrre+7N7xtEKHpak2Gua6haE3tDTQ5Q8e7i71
         P0Pk3xot8ieqTvNsIpjANCUALYUoKeyIs7SAJufupDbSNyHeQlwWWImV3OjUCP9f8+pn
         tQNA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796264934; x=1796869734;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=JS897tHbmdAjPpl99rc6ZGT+NM23HyEUaIfhBb6P8I4=;
        b=db17nJIYP3JphEjbAAS5KY4TAcNhIln65u0Q5eF2Yt9ymxZnjrhjTcYcoH0OhoVUYr
         xui1uuK/zk5WNqArUVn204gBwDjx8Oq/iU2jj8LeMW/unpE/3Tst3futB+KM7KCDabF+
         Q53ORPBBLQYjID79JrRqDsY0zvVPesPOt5VN3+5Yi/ztViQXcJrHEoC6OPAwP+oZnRJj
         EnaFOtwZ5+DAL69vu/lrc+e1xAAl0KG7FQ5iPtL/26fiZ9OJeVftklLKfvxXryCimQSj
         d4qC34yQyx62TaVbmF6EvX376OHV5rtGvbOfknae/CPG7CimMoNd24iXpQ+SUPwyNBTw
         qdTA==
X-Forwarded-Encrypted: i=1; AL+hErFsc5uCh+P0qEAK5S7UbRKBj2/Tm/WRol+nzbPMxlJe2eFMBmXQf2+1pVV2TJIMpqIwrH0=@vger.kernel.org
X-Gm-Message-State: APuU4Z+ecGtZSUAlBpjbH6u+Zpo7DcCYgmGtfP7FBQaSRIY0MDXNPlnT
	H66spbT3XYO1MEZeQtZl9PdEU8J29/ZT4ndiMUcM9ZuF2K0bKXnJ1qBel8vSgHnLESH+7B6M706
	YrM8LDkVIi9g19e2YHtCY9a16uxt43WGcsdwF1JXp
X-Gm-Gg: AZFdTZcadaqKvje7lOm2BzyeN4CDydEQzFvVm+dEYD7PuQO8aVI7yoF+agUf4jjq2vi
	ABh0zLP8c8qt2ejdZs31G/F1F0iPsuzhyqV8bh99IXUtupNF7IsUsqpZfFLvJ86oMnqm/U28aJk
	Hr5Bd7/9i04FuQP1VhoIihQU3oBHT1hjQFeLP7T3HaURJruHnhMe7Z392xeDJZhyoYAE2JcfzqR
	4An7BIvPnRyMWNaDlXdc4rDPtsTv9r3ELk1waPHaz3pm8s+cw54OcUg2JGvKgcIRklGd+EaSFsu
	psbyeBoOFJF0/4kodnDFQ/mx8aIdmBK2fOZjHH9XapsUTUgFRCVH9B0wzRzSNynDDbaYFRHKkg1
	QZr4DbUxIxdWcyDpt8LJFt1UwXu7+hAutBrxYeFCzPTW7SVTLvReb+j/VBwKF096ck8Ip1G4PuP
	948y9YbmZ3q5KfBzI1BNvOZjJz9uZZHObiU+yOPz9i9fu5XJZ/evFC7NWk6J3+H79bLdmYwN0DW
	WVd25hEgjpItMlt21W74gxJtgm3r2hMGyc=
X-Received: by 2002:a05:6512:1320:b0:5c1:a8c0:620f with SMTP id
 2adb3069b0e04-5c1bc817e34mr11762152e87.50.1796264933730; Wed, 02 Dec 2026
 18:28:53 -0800 (PST)
X-Mailing-List: bpf@vger.kernel.org
List-Id: <bpf.vger.kernel.org>
List-Post: <mailto:bpf@vger.kernel.org>
List-Help: <mailto:bpf+help@vger.kernel.org>
List-Subscribe: <mailto:bpf+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:bpf+unsubscribe@vger.kernel.org>
List-Owner: <mailto:bpf+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261124175824.60470-1-tianyi@cloudflare.com> <20261124175824.60470-5-tianyi@cloudflare.com>
In-Reply-To: <20261124175824.60470-5-tianyi@cloudflare.com>
From: Willem de Bruijn <willemb@google.com>
Date: Wed, 2 Dec 2026 21:28:16 -0500
X-Gm-Features: Aa3M54pTGcjoDRnBxK5pzVEpxhqNj0CcV8hF-8iXQBkq8S2hD8eWoMN7iLO1NC0
Message-ID: <CA+FuTSefrAdk7RRv+GAYaW6n3ZEohJhRDBY35pUK3S+3p0Dgjw@mail.gmail.com>
Subject: Re: [PATCH net-next v3 04/11] selftests: net: add flag to send a
 frame in xdp_helper
To: Tianyi Gao <tianyi@cloudflare.com>
Cc: netdev@vger.kernel.org, Jakub Kicinski <kuba@kernel.org>, 
	Paolo Abeni <pabeni@redhat.com>, Eric Dumazet <edumazet@kernel.org>, 
	"David S. Miller" <davem@davemloft.net>, Simon Horman <horms@kernel.org>, David Keogh <dkeogh@amazon.com>, 
	Jesper Dangaard Brouer <hawk@kernel.org>, Daniel Borkmann <daniel@iogearbox.net>, 
	David Woodhouse <dwmw2@infradead.org>, Dragos Tatulea <dtatulea@nvidia.com>, 
	Nimrod Oren <noren@nvidia.com>, Alasdair McWilliam <alasdair@mcwilliam.dev>, 
	Willem de Bruijn <willemdebruijn.kernel@gmail.com>, 
	Maciej Fijalkowski <maciej.fijalkowski@intel.com>, Stanislav Fomichev <sdf@fomichev.me>, 
	Magnus Karlsson <magnus.karlsson@intel.com>, David Ahern <dsahern@kernel.org>, 
	Ido Schimmel <idosch@nvidia.com>, Alexei Starovoitov <ast@kernel.org>, 
	John Fastabend <john.fastabend@gmail.com>, Donald Hunter <donald.hunter@gmail.com>, 
	Andrew Lunn <andrew+netdev@lunn.ch>, Jonathan Corbet <corbet@lwn.net>, 
	Shuah Khan <skhan@linuxfoundation.org>, Shuah Khan <shuah@kernel.org>, 
	Randy Dunlap <rdunlap@infradead.org>, Breno Leitao <leitao@debian.org>, 
	=?UTF-8?B?QXNiasO4cm4gU2xvdGggVMO4bm5lc2Vu?= <ast@fiberby.net>, 
	Danielle Ratson <danieller@nvidia.com>, Kuniyuki Iwashima <kuniyu@google.com>, bpf@vger.kernel.org, 
	linux-doc@vger.kernel.org, linux-kselftest@vger.kernel.org, 
	kernel-team@cloudflare.com, nh-open-source@amazon.com, 
	Stephen Hemminger <stephen@networkplumber.org>, "Gustavo A. R. Silva" <gustavoars@kernel.org>, 
	"Remy D. Farley" <one-d-wide@protonmail.com>, Amery Hung <ameryhung@gmail.com>, 
	Andrii Nakryiko <andrii@kernel.org>, Andy Roulin <aroulin@nvidia.com>, 
	Anil Kaushik <anilkaushikwireless@gmail.com>, Demos Ra <demosthenes.ra@gmail.com>, 
	Eduard Zingerman <eddyz87@gmail.com>, Emil Tsalapatis <emil@etsalapatis.com>, 
	Hangbin Liu <hangbin.liu@linux.dev>, Ihor Solodrai <ihor.solodrai@linux.dev>, 
	Jiayuan Chen <jiayuan.chen@linux.dev>, Jiri Olsa <jolsa@kernel.org>, Joe Damato <joe@dama.to>, 
	Kumar Kartikeya Dwivedi <memxor@gmail.com>, Li RongQing <lirongqing@baidu.com>, 
	Louis Scalbert <louis.scalbert@6wind.com>, Marc Kleine-Budde <mkl@pengutronix.de>, 
	Martin KaFai Lau <martin.lau@linux.dev>, Martin Karsten <mkarsten@uwaterloo.ca>, 
	Matt Bobrowski <mattbobrowski@google.com>, Michael Bommarito <michael.bommarito@gmail.com>, 
	Nikolay Aleksandrov <razor@blackwall.org>, Runyu Xiao <runyu.xiao@seu.edu.cn>, Song Liu <song@kernel.org>, 
	Thorsten Leemhuis <linux@leemhuis.info>, Wang Zhan <wang.zhan@smartx.com>, 
	Yonghong Song <yonghong.song@linux.dev>, Zhou Qiuyue <n0ps1edzz@gmail.com>, 
	Sebastian Andrzej Siewior <bigeasy@linutronix.de>, Jeff Layton <jlayton@kernel.org>, 
	Tianyi Gao <tianyi.gao@linux.dev>
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

On Tue, Nov 24, 2026 at 12:59=E2=80=AFPM Tianyi Gao <tianyi@cloudflare.com>=
 wrote:
>
> xdp_helper only binds an XDP socket and waits. Tests in selftests/net
> have no way to send a frame through the AF_XDP TX path.
>
> Add a -t option that takes one Ethernet frame in hex. With -t, the
> helper also creates a TX ring, sends the frame and exits. It returns 1
> if sendto() fails. Without -t, nothing changes.
>
> The test passes the whole frame in hex, so xdp_helper does not need to
> know about IP or UDP.
>
> -t binds the socket in copy mode. Copy mode sends the frame within
> sendto(), so the helper can exit right after it. In zerocopy mode,
> sendto() only wakes up the driver, which may send the frame after the
> helper has exited and closed the socket. Also, the extra headroom is
> added when copy mode allocates an skb for the frame in xsk_build_skb().
>
> send_frame() follows tools/testing/selftests/net/lib/xsk/xsk.c and
> tools/testing/selftests/bpf/prog_tests/xdp_metadata.c. XDP_PGOFF_TX_RING
> (0x80000000) does not fit in a 32-bit off_t. xsk.c also passes it to
> mmap() without _FILE_OFFSET_BITS, so xdp_helper does not define it
> either.
>
> Signed-off-by: Tianyi Gao <tianyi@cloudflare.com>
> ---
> v3:
> - Bind in copy mode with -t (Sashiko).
>
> v2:
> - Exit after sendto() and do not wait for the TX completion, as
>   xdp_metadata.c does.
> - Drop the _FILE_OFFSET_BITS define, as xsk.c does.
> ---
>  tools/testing/selftests/net/lib/xdp_helper.c | 83 ++++++++++++++++++--
>  1 file changed, 75 insertions(+), 8 deletions(-)
>
> diff --git a/tools/testing/selftests/net/lib/xdp_helper.c b/tools/testing=
/selftests/net/lib/xdp_helper.c
> index eb025a9f35b1..e17768816032 100644
> --- a/tools/testing/selftests/net/lib/xdp_helper.c
> +++ b/tools/testing/selftests/net/lib/xdp_helper.c
> @@ -19,15 +19,65 @@
>
>  static void print_usage(const char *bin)
>  {
> -       fprintf(stderr, "Usage: %s ifindex queue_id [-z]\n\n"
> -               "where:\n\t-z: force zerocopy mode", bin);
> +       fprintf(stderr, "Usage: %s ifindex queue_id [-z] [-t frame_hex]\n=
\n"
> +               "where:\n\t-z: force zerocopy mode\n"
> +               "\t-t: send one frame, given in hex, and exit\n", bin);
> +}
> +
> +static int parse_frame(unsigned char *buf, const char *hex)
> +{
> +       size_t len =3D strlen(hex) / 2;
> +       size_t i;
> +
> +       if (!len || len > 2048 || strlen(hex) % 2)
> +               return -1;
> +       for (i =3D 0; i < len; i++)
> +               if (sscanf(hex + 2 * i, "%2hhx", &buf[i]) !=3D 1)
> +                       return -1;
> +       return len;
> +}
> +
> +static int send_frame(int sock_fd, __u32 len)
> +{
> +       struct xdp_mmap_offsets off;
> +       socklen_t optlen =3D sizeof(off);
> +       struct xdp_desc *desc;
> +       size_t tx_sz;
> +       int ret =3D 0;
> +       char *tx;
> +
> +       if (getsockopt(sock_fd, SOL_XDP, XDP_MMAP_OFFSETS, &off, &optlen)=
) {
> +               perror("getsockopt failed");
> +               return 1;
> +       }
> +
> +       tx_sz =3D off.tx.desc + NUM_DESC * sizeof(*desc);
> +       tx =3D mmap(NULL, tx_sz, PROT_READ | PROT_WRITE, MAP_SHARED, sock=
_fd,
> +                 XDP_PGOFF_TX_RING);
> +       if (tx =3D=3D MAP_FAILED) {
> +               perror("TX ring mmap failed");
> +               return 1;
> +       }
> +
> +       desc =3D (struct xdp_desc *)(tx + off.tx.desc);
> +       desc->addr =3D 0;
> +       desc->len =3D len;
> +       __atomic_store_n((__u32 *)(tx + off.tx.producer), 1, __ATOMIC_REL=
EASE);
> +
> +       if (sendto(sock_fd, NULL, 0, MSG_DONTWAIT, NULL, 0) < 0) {
> +               perror("sendto failed");
> +               ret =3D 1;
> +       }
> +
> +       munmap(tx, tx_sz);
> +       return ret;
>  }
>
>  /* this is a simple helper program that creates an XDP socket and does t=
he
>   * minimum necessary to get bind() to succeed.
>   *
> - * this test program is not intended to actually process packets, but co=
uld be
> - * extended in the future if that is actually needed.
> + * without -t it does not process packets. with -t it sends one frame
> + * through the TX ring and exits.
>   *
>   * it is used by queues.py to ensure the xsk netlinux attribute is set
>   * correctly.
> @@ -37,13 +87,15 @@ int main(int argc, char **argv)
>         struct xdp_umem_reg umem_reg =3D { 0 };
>         struct sockaddr_xdp sxdp =3D { 0 };
>         int num_desc =3D NUM_DESC;
> +       int frame_len =3D 0;
>         void *umem_area;
>         int retry =3D 0;
>         int ifindex;
>         int sock_fd;
>         int queue;
> +       int i;
>
> -       if (argc !=3D 3 && argc !=3D 4) {
> +       if (argc < 3) {
>                 print_usage(argv[0]);
>                 return 1;
>         }
> @@ -94,9 +146,21 @@ int main(int argc, char **argv)
>         sxdp.sxdp_queue_id =3D queue;
>         sxdp.sxdp_flags =3D 0;
>
> -       if (argc > 3) {
> -               if (!strcmp(argv[3], "-z")) {
> -                       sxdp.sxdp_flags =3D XDP_ZEROCOPY;
> +       for (i =3D 3; i < argc; i++) {
> +               if (!strcmp(argv[i], "-z")) {
> +                       sxdp.sxdp_flags |=3D XDP_ZEROCOPY;
> +               } else if (!strcmp(argv[i], "-t") && i + 1 < argc) {

minor: if respinning, probably time to convert to getopt.

> +                       sxdp.sxdp_flags |=3D XDP_COPY;
> +                       frame_len =3D parse_frame(umem_area, argv[++i]);
> +                       if (frame_len < 0) {
> +                               print_usage(argv[0]);
> +                               return 1;
> +                       }
> +                       if (setsockopt(sock_fd, SOL_XDP, XDP_TX_RING, &nu=
m_desc,
> +                                      sizeof(num_desc))) {
> +                               perror("setsockopt XDP_TX_RING failed");
> +                               return 1;
> +                       }
>                 } else {
>                         print_usage(argv[0]);
>                         return 1;
> @@ -119,6 +183,9 @@ int main(int argc, char **argv)
>                 }
>         }
>
> +       if (frame_len)
> +               return send_frame(sock_fd, frame_len);
> +
>         ksft_ready();
>         ksft_wait();
>
> --
> 2.56.0
>
>
