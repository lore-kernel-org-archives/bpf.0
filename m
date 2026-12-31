Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798680814;
	b=FwI3qvlV59eWbKEOfhr40cipwBG1YneJCapBrFrscmVSD4DqWxK+YgnapX1gQEwQ75WX
	 mi5qsqJu/RJ/ICkwFPgwVPy9lWJAe65L9OKgVgf8hiccXeCgIX57vdPkYOnKM33rfY4Oe
	 Nhj6j+eAsXj/MfIrCAObboza1EfxjrkFVMKJ359t2GzJHxqwwoWd0QO0o7qCCYxGZOEq3
	 sbEtuCaSISuVZBTxlm4KQlXQcZVxUyyCwTqO4G9Oh6KZdRV9UZSmmoJ3OIhcMfmSKnd7R
	 YS9V/4YThUq8Gb62B+XFgBJDWcX4P+awpfqn3bpF0sG52yx/wTrH7F0Q1qMXSkO4h0g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798680814;
	h=Received:DKIM-Signature:Subject:From:To:Cc:Date:Message-ID:
	 In-Reply-To:References:X-sashiko-severity:Content-Type:
	 Content-Transfer-Encoding:MIME-Version;
	bh=uy8HrcQ/Q81yIlN46tXbVngzmK7+qEz2Bwqro2Fty4Y=;
	b=BTbf52Wm/wVL9VmppgFIHlNCTkJs5W2AK384Q/Lp/mPCG2rUGT34u8I+ecI6Bbk5WxT2
	 6/9DRwZcvfj3CbBxVjFvanMq4L4UB+FzvnISYMOkW1aUs07HTB5Eh4C81XTjse4XAQHPE
	 NfQQ/gY8gRfMDdqQR1xOUcgucAx/U+q+GWHMUMIiWpUCE86VSd1ycPSRO3ke4rDUqxpEW
	 epeISOAk+1ykcY377ZDh82pX8RAFQHCsv6sjtLA43/sjMP1C1yH6IPxheLymAlLU4eMe1
	 OHiFxb2n8PDTPv0qL0kpazBTNfVxPAWcA3Dnbo4ZGJGxNt8CttZr73BFl5+EMZUV1eA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=WcirEuz7;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 85F35606A31F;
	Thu, 31 Dec 2026 01:33:34 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=WcirEuz7
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 155401F000DB;
	Thu, 31 Dec 2026 01:33:33 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798680814;
	bh=uy8HrcQ/Q81yIlN46tXbVngzmK7+qEz2Bwqro2Fty4Y=;
	h=Subject:From:To:Cc:Date:In-Reply-To:References;
	b=WcirEuz78Zd+RktISgc6jv58X06to2mXoBSVwRP2Es8UFXWIF5fi7XK1CBWG6/O6a
	 dWZVYN+r384d0nkAw8VeTHXNAgg1yZEceT0Bth3qsQzv/KbRvoHOELBTSLnAkDx5Ps
	 UF9RRcxv1ojRwJv1yl1nNwpptyeWIyEbAMhs8RoypxZm5jiHgYyiIsBRHQJsoJBIT7
	 eA8nAvQuI+OIAvL+9GtWESv72cMHCCY+UJA+mZZ+wtm9q27XC/zCE7Txj1HhO/PzIS
	 D82meqMzvnOL2oXPunkKtyKCDYTl+kDh/cbTHlPvFQzmrTRRkQoxv+UHRsPKSfYQEj
	 bU8N+SZL9acmQ==
Subject:
 Re: [PATCH net v3 3/3] selftests/bpf: test End.DT6 decapsulation in End.BPF
From: netdev-bot+sashiko@kernel.org
To: leegun25@proton.me
Cc: netdev@vger.kernel.org, bpf@vger.kernel.org, andrea.mayer@uniroma2.it,
 davem@davemloft.net, edumazet@kernel.org, kuba@kernel.org, pabeni@redhat.com,
 willemb@google.com, horms@kernel.org, ast@kernel.org, daniel@iogearbox.net,
 andrii@kernel.org, eddyz87@gmail.com, memxor@gmail.com, martin.lau@linux.dev,
 john.fastabend@gmail.com, sdf@fomichev.me, stefano.salsano@uniroma2.it,
 hangbin.liu@linux.dev
Date: Thu, 31 Dec 2026 01:33:32 +0000
Message-ID: <179868081264.2435140.6820330726680476723@kernel.org>
In-Reply-To: <20261228163024.2263747-3-leegun25@proton.me>
References: <20261228163024.2263747-3-leegun25@proton.me>
X-sashiko-severity: Medium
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

Thank you for your contribution! Sashiko AI review found 3 potential
issue(s) to consider.

Critical: 0 · High: 0 · Medium: 1 · Low: 2

If you believe none of the issues are legitimate, please reply to each
issue of Medium severity or higher and explain why the AI is wrong.
If any of them are legitimate and you plan to respin, please let patchwork
know by including "pw-bot: cr" as a separate line at the end of your reply
(one such reply per series is enough).

New issues:
- [Medium] The new end_dt6_ip6cb subtest can fail at sendto() in
  send_hbh_packet() before End.DT6 is exercised, because nothing ensures…
- [Low] The new `#include <linux/seg6.h>` is the first include in
  tools/testing/selftests/bpf/prog_tests/lwt_seg6local.c (line 35),…
- [Low] selftests/bpf: non-conforming multi-line comment style in
  run_lwt_seg6local()

--

selftests/bpf: test End.DT6 decapsulation in End.BPF

This commit adds two local-delivery subtests, end_dt6_local and
end_dt6_ip6cb, alongside the existing forwarding test in lwt_seg6local. The
first checks UDP payload delivery after End.DT6 decapsulation through a VRF
local route. The second sends an outer IPv6 packet with a Hop-by-Hop header
and an SRH to test the IP6CB reset.

> diff --git a/tools/testing/selftests/bpf/prog_tests/lwt_seg6local.c b/tools/testing/selftests/bpf/prog_tests/lwt_seg6local.c
> index 1b25d5c5f8fb8..47b9f73b2d7eb 100644
> --- a/tools/testing/selftests/bpf/prog_tests/lwt_seg6local.c
> +++ b/tools/testing/selftests/bpf/prog_tests/lwt_seg6local.c

[ ... ]

> + * The end_dt6_ip6cb test sends an IPv6 packet with a Hop-by-Hop
> + * header and an SRH from NS4, and verifies delivery of the inner
> + * packet to a raw socket in NS5.
>   */
>  
> +#include <linux/seg6.h>
> +
>  #include "network_helpers.h"
>  #include "test_progs.h"

[Severity: Low]
Can this include order break the build of
tools/testing/selftests/bpf/prog_tests/lwt_seg6local.c, and so test_progs, on
musl?

<linux/seg6.h> is now the first include, so <linux/in6.h> is processed before
<netinet/in.h>. For C libraries other than glibc,
include/uapi/linux/libc-compat.h then falls back to enabling the kernel
definitions:

#ifndef __UAPI_DEF_IN6_ADDR
#define __UAPI_DEF_IN6_ADDR		1
#endif

The libc header is reached afterwards through network_helpers.h ->
<arpa/inet.h> -> <netinet/in.h>, and it defines struct in6_addr, struct
sockaddr_in6 and struct ipv6_mreq a second time. glibc builds are not
affected.

Commit 16b795cc5952 ("selftests/bpf: Fix redefinition errors compiling
lwt_reroute.c") fixed the same errors in a sibling test by including
<netinet/in.h> before any uapi headers.

Could <linux/seg6.h> be moved below network_helpers.h and test_progs.h, or
<netinet/in.h> be included first?

[ ... ]

> +static int send_hbh_packet(void)
> +{

[ ... ]

> +	fd = socket(AF_INET6, SOCK_RAW, IPPROTO_RAW);
> +	if (!ASSERT_OK_FD(fd, "raw socket"))
> +		goto out;
> +	err = setsockopt(fd, SOL_SOCKET, SO_BINDTODEVICE,
> +			 "veth7", sizeof("veth7"));
> +	if (!ASSERT_OK(err, "bind raw device"))
> +		goto close_fd;

[ ... ]

> +	dst.sin6_addr = pkt.outer.daddr;
> +	bytes = sendto(fd, &pkt, len, 0, (struct sockaddr *)&dst, sizeof(dst));
> +	if (ASSERT_EQ(bytes, len, "send HBH packet"))
> +		ret = 0;

[Severity: Medium]
Is veth7 in NS4 guaranteed to have a usable IPv6 source address when
send_hbh_packet() in
tools/testing/selftests/bpf/prog_tests/lwt_seg6local.c reaches this sendto()?

setup() adds fb00::78 to veth7 without nodad, and nothing waits for duplicate
address detection to finish:

	SYS(fail, "ip -n %s%d -6 addr add fb00::%d%d/16 dev veth%d scope link",
	    NETNS_BASE, ns, local_id, peer_id, local_id);

SO_BINDTODEVICE only selects the device. The source address in pkt.outer does
not help either, because rawv6_sendmsg() does the route and source lookup
before it handles the supplied header:

rawv6_sendmsg()
  ip6_dst_lookup_flow()
    ip6_dst_lookup_tail()
      ip6_route_get_saddr()
        ipv6_dev_get_saddr()
  rawv6_send_hdrinc()

If the test namespaces inherit use_oif_addrs_only=1 and the veth7 addresses
are still tentative, ipv6_dev_get_saddr() returns -EADDRNOTAVAIL. The "send
HBH packet" assertion then fails before End.DT6 is exercised.

With the default use_oif_addrs_only=0, the lookup can fall back to fc42::1 on
lo in NS4, so the default configuration is not affected.

The patch already uses nodad for the NS5 addresses. Could the same be done for
fb00::78 on veth7?

[ ... ]

> @@ -158,14 +288,28 @@ void test_lwt_seg6local(void)
>  	if (!ASSERT_EQ(bytes, sizeof(foobar), "send packet"))
>  		goto close_client;
>  
> +receive:
>  	/* Verify we received all expected bytes */
>  	bytes = read(sfd, buf, sizeof(buf));
> -	if (!ASSERT_EQ(bytes, sizeof(buf), "receive packet"))
> -		goto close_client;
> -	ASSERT_STREQ(buf, foobar, "check udp packet");
> +	if (test == DT6_IP6CB) {
> +		/* The raw socket may also receive the IPv6 header
> +		 * if the transport header has not been fixed.
> +		 */
> +		if (!ASSERT_TRUE(bytes == sizeof(foobar) ||
> +				 bytes == sizeof(struct ipv6hdr) + sizeof(foobar),
> +				 "receive raw packet"))
> +			goto close_client;
> +		ASSERT_MEMEQ(buf + bytes - sizeof(foobar), foobar,
> +			     sizeof(foobar), "check raw payload");
> +	} else {
> +		if (!ASSERT_EQ(bytes, sizeof(foobar), "receive packet"))
> +			goto close_client;
> +		ASSERT_MEMEQ(buf, foobar, sizeof(foobar), "check udp packet");
> +	}
>  
>  close_client:
> -	close(cfd);
> +	if (cfd >= 0)
> +		close(cfd);
>  close_server:
>  	close(sfd);
>  close_netns:

[Severity: Low]
This isn't a bug, but the new multi-line comment in run_lwt_seg6local()
puts its text on the same line as the opening /*. The BPF subsystem,
including tools/testing/selftests/bpf/, uses the regular kernel
multi-line comment style for new comments, even in files where older
comments still use the other form:

		/*
		 * The raw socket may also receive the IPv6 header
		 * if the transport header has not been fixed.
		 */

Could the opening /* be moved to its own line if you respin?

-- 
Sashiko AI review · https://netdev-ai.bots.linux.dev/sashiko/#/patchset/20261228163024.2263747-0-leegun25%40proton.me
