Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797290486;
	b=Zad/rX86OjfcGmu1vZuPCPXb8nBF7wG6gNZ/vx15dxadKTlrW6eRgikDk5l4KHK/5Ey/
	 K838rMQuvgOifCnBEArBbvrRCaqmCVaxUMPo1dYjbkm1w0TOVJ3iZNCILog4F0h2HybVB
	 /CVqPmV38SHw78empBsPNip76IwZ1PM85JnTeyfDrZGBm9A4lTX6KXNY2mcqoP1cgS210
	 tDX1M2DwalcMwF/GbrBrG4/Ell4O3lfLQe6lmElp8G8hPxAEbsHdGuL6myaoBFRlb7xls
	 Reh15yq06Gw8Q/31X4zliGS5effzR57MhPMgqi/wfyIrgPONl4qZa9Wwx5S9nd0UNpg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797290486;
	h=Received:DKIM-Signature:Subject:From:To:Cc:Date:Message-ID:
	 In-Reply-To:References:X-sashiko-severity:Content-Type:
	 Content-Transfer-Encoding:MIME-Version;
	bh=hvKNgnishQClwDWbGj++me8k9nPqL7SOoeeQMKFVtjE=;
	b=YWkUMyVwqSPbg7XHJsII6XgkpEW1VsFCTdsUVtyCgAg/WG8CGPXUQmIhS0iKdXwy8Tj3
	 sG2rPqZFVhIWsoYm8jqEY6NK93GlD8a0ze5nSqhDRydsNCncC/7McL3X3hbx2CWvMmApq
	 vMcmyslSVVp18w6uj0m73zzSM7HEIThs+1wMG70/Qla5OoXuhO6R7zsJLeu5IAHcdF8Nh
	 hgb4F/EW5nGG9t+Enyjxnl82JEIEmpyQZPaR4F08tF+jFvaumQZu/8S+UjOCVJzfAD+m7
	 Lm1SqISmfb38DjPkh6e7kakXVfB7IMjdNgGki2NzZ4lkUUJ7veHTVg1vy6G97CMov+g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=jpyjlfgf;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A85CC606A326;
	Mon, 14 Dec 2026 23:21:26 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=jpyjlfgf
Received: by smtp.kernel.org (Postfix) with ESMTPSA id A68DA1F0156A;
	Mon, 14 Dec 2026 23:21:22 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797290486;
	bh=hvKNgnishQClwDWbGj++me8k9nPqL7SOoeeQMKFVtjE=;
	h=Subject:From:To:Cc:Date:In-Reply-To:References;
	b=jpyjlfgf90GkAnRwVVX4sbFMQuL+Yuska0NnagX4afuWLoqk4xunqMk23Mr850M1u
	 PXz/NpmiJte+kyWM9+R/VzcfBxSN3IMj4Qa+UccWZPftkn0e5Sy3ZYHk1VIFv3ycmR
	 cDCL7cnQFJym1l+a1u8RzclavNE8psf3VtMQlZ21G1uf8ifxDTvAgEG8AQGbLUFaSz
	 cf5FA6IQiLTIWMJuJHZQAHV1T7tVoygvIqz930cvC3SvnW+wRa4hHfYKUvzagpjU/D
	 OFNfPx2187IwGuYVE5Ui1P9MCWdEjycc9L55JhZfYKgTXit0XGyQGeCTZvnCrNEotG
	 N5IhOI82RH3wg==
Subject: Re: [PATCH net-next v4 04/13] selftests: net: add an option to send a
 frame in xdp_helper
From: netdev-bot+sashiko@kernel.org
To: tianyi@cloudflare.com
Cc: netdev@vger.kernel.org, kuba@kernel.org, pabeni@redhat.com,
 edumazet@kernel.org, willemb@google.com, davem@davemloft.net,
 horms@kernel.org, dkeogh@amazon.com, hawk@kernel.org, daniel@iogearbox.net,
 dwmw2@infradead.org, dtatulea@nvidia.com, noren@nvidia.com,
 alasdair@mcwilliam.dev, willemdebruijn.kernel@gmail.com,
 maciej.fijalkowski@intel.com, sdf@fomichev.me, magnus.karlsson@intel.com,
 dsahern@kernel.org, idosch@nvidia.com, ast@kernel.org,
 john.fastabend@gmail.com, donald.hunter@gmail.com, andrew+netdev@lunn.ch,
 corbet@lwn.net, skhan@linuxfoundation.org, shuah@kernel.org,
 rdunlap@infradead.org, leitao@debian.org, ast@fiberby.net,
 danieller@nvidia.com, kuniyu@google.com, bpf@vger.kernel.org,
 linux-doc@vger.kernel.org, linux-kselftest@vger.kernel.org,
 kernel-team@cloudflare.com, nh-open-source@amazon.com,
 stephen@networkplumber.org, gustavoars@kernel.org, one-d-wide@protonmail.com,
 ameryhung@gmail.com, andrii@kernel.org, aroulin@nvidia.com,
 anilkaushikwireless@gmail.com, demosthenes.ra@gmail.com, eddyz87@gmail.com,
 emil@etsalapatis.com, hangbin.liu@linux.dev, ihor.solodrai@linux.dev,
 jiayuan.chen@linux.dev, jolsa@kernel.org, joe@dama.to, memxor@gmail.com,
 lirongqing@baidu.com, louis.scalbert@6wind.com, mkl@pengutronix.de,
 martin.lau@linux.dev, mkarsten@uwaterloo.ca, mattbobrowski@google.com,
 michael.bommarito@gmail.com, razor@blackwall.org, runyu.xiao@seu.edu.cn,
 song@kernel.org, linux@leemhuis.info, wang.zhan@smartx.com,
 yonghong.song@linux.dev, n0ps1edzz@gmail.com, bigeasy@linutronix.de,
 jlayton@kernel.org, tianyi.gao@linux.dev
Date: Mon, 14 Dec 2026 23:21:22 +0000
Message-ID: <179729048222.3136.10788599485773761473@kernel.org>
In-Reply-To: <84e158f712dba8efe10ae24add474656008841ce.1796916434.git.tianyi@cloudflare.com>
References: <84e158f712dba8efe10ae24add474656008841ce.1796916434.git.tianyi@cloudflare.com>
X-sashiko-severity: Low
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 8bit
X-Mailing-List: bpf@vger.kernel.org
List-Id: <bpf.vger.kernel.org>
List-Post: <mailto:bpf@vger.kernel.org>
List-Help: <mailto:bpf+help@vger.kernel.org>
List-Subscribe: <mailto:bpf+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:bpf+unsubscribe@vger.kernel.org>
List-Owner: <mailto:bpf+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0

Thank you for your contribution! Sashiko AI review found more severe
issue(s) in other patches of this series. This mail is only an FYI, in case
you want to address the nit picks below when you respin.

Low priority / nit picks for your consideration:

- [Low] In tools/testing/selftests/net/lib/xdp_helper.c, main() accepts
  -z and -t together, but that combination can never work.
- [Low] parse_frame() in tools/testing/selftests/net/lib/xdp_helper.c
  checks each byte pair with `sscanf(hex + 2 * i, "%2hhx", &buf[i]) !=…
- [Low] selftests: net: 32-bit off_t overflow in send_frame() mmap() of
  TX ring

--

selftests: net: add an option to send a frame in xdp_helper

This adds a -t option to xdp_helper. It takes one Ethernet frame in hex,
creates a TX ring, binds the socket in copy mode, sends the frame and
exits. Options are now parsed with getopt() and still come after ifindex
and queue_id.

> diff --git a/tools/testing/selftests/net/lib/xdp_helper.c b/tools/testing/selftests/net/lib/xdp_helper.c
> index eb025a9f35b18..87b45f0538ee9 100644
> --- a/tools/testing/selftests/net/lib/xdp_helper.c
> +++ b/tools/testing/selftests/net/lib/xdp_helper.c
> @@ -19,15 +19,65 @@
>  
>  static void print_usage(const char *bin)
>  {
> -	fprintf(stderr, "Usage: %s ifindex queue_id [-z]\n\n"
> -		"where:\n\t-z: force zerocopy mode", bin);
> +	fprintf(stderr, "Usage: %s ifindex queue_id [-z] [-t frame_hex]\n\n"
> +		"where:\n\t-z: force zerocopy mode\n"
> +		"\t-t: send one frame, given in hex, and exit\n", bin);
> +}
> +
> +static int parse_frame(unsigned char *buf, const char *hex)
> +{
> +	size_t len = strlen(hex) / 2;
> +	size_t i;
> +
> +	if (!len || len > 2048 || strlen(hex) % 2)
> +		return -1;
> +	for (i = 0; i < len; i++)
> +		if (sscanf(hex + 2 * i, "%2hhx", &buf[i]) != 1)
> +			return -1;

[Severity: Low]
Does this check reject malformed hex? The %x conversion skips leading
whitespace, and that whitespace does not count toward the field width. It
also accepts a '+' or '-' sign and succeeds after a single hex digit. So
sscanf() still returns 1 for input like this:

  "1g"   -> 0x01, the 'g' is ignored
  "-1"   -> 0xff
  " 123" -> reads "12", then "23" on the next pass

In each case parse_frame() sends a different frame instead of returning
-1.

Would it make sense to check each character with isxdigit() before
converting?

> +	return len;
> +}
> +

[ ... ]

> @@ -94,13 +148,37 @@ int main(int argc, char **argv)
>  	sxdp.sxdp_queue_id = queue;
>  	sxdp.sxdp_flags = 0;
>  
> -	if (argc > 3) {
> -		if (!strcmp(argv[3], "-z")) {
> -			sxdp.sxdp_flags = XDP_ZEROCOPY;
> -		} else {
> +	optind = 3; /* skip ifindex and queue_id */
> +	while ((opt = getopt(argc, argv, "zt:")) != -1) {
> +		switch (opt) {
> +		case 'z':
> +			sxdp.sxdp_flags |= XDP_ZEROCOPY;
> +			break;
> +		case 't':
> +			sxdp.sxdp_flags |= XDP_COPY;
> +			frame = optarg;
> +			break;

[Severity: Low]
What happens when -z and -t are passed together? Both flags end up in
sxdp.sxdp_flags, and the kernel always rejects that pair:

net/xdp/xsk_buff_pool.c:xp_assign_dev() {
    ...
	force_zc = flags & XDP_ZEROCOPY;
	force_copy = flags & XDP_COPY;

	if (force_zc && force_copy)
		return -EINVAL;
    ...
}

As a result, "xdp_helper IFINDEX Q -z -t HEX" gets through option
parsing and parse_frame(). It sets up the TX ring and then exits with
"bind failed: Invalid argument" and status 1. That error looks like a
driver or kernel problem rather than a usage error.

print_usage() also lists [-z] [-t frame_hex] as independent options. It
does not say that -t forces copy mode or that it conflicts with -z. That
is only explained in the commit message.

Could main() reject this combination with print_usage()? Could the usage
text also say that -t uses copy mode?

> +		default:
> +			print_usage(argv[0]);
> +			return 1;
> +		}
> +	}

[ ... ]

> @@ -19,15 +19,65 @@
>  
>  static void print_usage(const char *bin)
>  {
> -	fprintf(stderr, "Usage: %s ifindex queue_id [-z]\n\n"
> -		"where:\n\t-z: force zerocopy mode", bin);
> +	fprintf(stderr, "Usage: %s ifindex queue_id [-z] [-t frame_hex]\n\n"
> +		"where:\n\t-z: force zerocopy mode\n"
> +		"\t-t: send one frame, given in hex, and exit\n", bin);
> +}
> +
> +static int parse_frame(unsigned char *buf, const char *hex)
> +{
> +	size_t len = strlen(hex) / 2;
> +	size_t i;
> +
> +	if (!len || len > 2048 || strlen(hex) % 2)
> +		return -1;
> +	for (i = 0; i < len; i++)
> +		if (sscanf(hex + 2 * i, "%2hhx", &buf[i]) != 1)
> +			return -1;
> +	return len;
> +}
> +
> +static int send_frame(int sock_fd, __u32 len)
> +{
> +	struct xdp_mmap_offsets off;
> +	socklen_t optlen = sizeof(off);
> +	struct xdp_desc *desc;
> +	size_t tx_sz;
> +	int ret = 0;
> +	char *tx;
> +
> +	if (getsockopt(sock_fd, SOL_XDP, XDP_MMAP_OFFSETS, &off, &optlen)) {
> +		perror("getsockopt failed");
> +		return 1;
> +	}
> +
> +	tx_sz = off.tx.desc + NUM_DESC * sizeof(*desc);
> +	tx = mmap(NULL, tx_sz, PROT_READ | PROT_WRITE, MAP_SHARED, sock_fd,
> +		  XDP_PGOFF_TX_RING);
> +	if (tx == MAP_FAILED) {
> +		perror("TX ring mmap failed");
> +		return 1;
> +	}
> +
> +	desc = (struct xdp_desc *)(tx + off.tx.desc);
> +	desc->addr = 0;
> +	desc->len = len;
> +	__atomic_store_n((__u32 *)(tx + off.tx.producer), 1, __ATOMIC_RELEASE);
> +
> +	if (sendto(sock_fd, NULL, 0, MSG_DONTWAIT, NULL, 0) < 0) {
> +		perror("sendto failed");
> +		ret = 1;
> +	}
> +
> +	munmap(tx, tx_sz);
> +	return ret;
>  }
>  
>  /* this is a simple helper program that creates an XDP socket and does the
>   * minimum necessary to get bind() to succeed.
>   *
> - * this test program is not intended to actually process packets, but could be
> - * extended in the future if that is actually needed.
> + * without -t it does not process packets. with -t it sends one frame
> + * through the TX ring and exits.
>   *
>   * it is used by queues.py to ensure the xsk netlinux attribute is set
>   * correctly.

[Severity: Low]
XDP_PGOFF_TX_RING is 0x80000000, which does not fit in a signed 32-bit
off_t. Neither xdp_helper.c nor net/lib/Makefile defines
_FILE_OFFSET_BITS=64. On a 32-bit glibc build (i386, armhf) the
offset therefore reaches mmap() as INT_MIN.

If the libc sign-extends that value when it builds the 64-bit or
mmap2 page offset, xsk_mmap() reconstructs a byte offset from
vm_pgoff that no longer equals XDP_PGOFF_TX_RING. It then returns
-EINVAL, send_frame() fails with "TX ring mmap failed", and any
test using -t fails on those targets.

The commit message cites xsk.c as precedent. However, xsk.c passes
the same offsets the same way, so it has the same exposure. It does
not show that this is safe.

Was -t tried on a 32-bit build? Would it be simpler to call mmap64()
here, which is already visible since lib.mk sets _GNU_SOURCE? Or
could xdp_helper be built with -D_FILE_OFFSET_BITS=64 in
net/lib/Makefile? Either way, the result would not depend on how the
libc converts the offset.

-- 
Sashiko AI review · https://netdev-ai.bots.linux.dev/sashiko/#/patchset/cover.1796916434.git.tianyi%40cloudflare.com
