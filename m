Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798764196;
	b=1AbYfz3IL6E+XrujcPeG8ob2HLdN1Ot1FMi+CgKQEwb/Wby+JvuHnsKffD5Hi/s8O3/B
	 Rn4wOv13hBjZNerUdk3eU55Z6aJONQCi6WwG07+LXLAX6+z3qsiTDDiywFtYNk3nd9Ycx
	 eUjM+umUksAEPjGV6KUlWQedKvC4nF/qwwCWButkdIGDlw/QBP433yInddFj00bCOoJ+m
	 fqI48ZxHN+Wsg8ef1pb8IHkuwXn9Uk6HLWsaJj6DvuZsZLSyxnRsaW6sf3WAtsOapBPrY
	 4OePSi2zvE1NFSoo1sHAw3cPIu1XABHrIYMXIyrwZ9nDD8B+rFjwwr+LX59IdyIfmMg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798764196;
	h=Received:DKIM-Signature:Subject:From:To:Cc:Date:Message-ID:
	 In-Reply-To:References:X-sashiko-severity:Content-Type:
	 Content-Transfer-Encoding:MIME-Version;
	bh=Jjbr+p86ko+zEgNvVy9gPjDbpEsTLXlR9LRNkCj9URE=;
	b=ji74r81AFHIcueJ8aSVHYJdlBixxUUrOobNvQoRwgZKmhJv7bR8ZKkzjK6uaLHUBfrua
	 kvGwUXN6bhbnhCLPlkO0rLUjP41vAXrvk2s93vFwcL6h6oklHan8iZRVvoonSuDM7yNqC
	 vRLVeMBj6YcylY7bDj+Pk6KuHDDlF2+BchuHQYRNwffWkW0pe6nA3CIB9HPuWUSxpWXC3
	 oIoLK3CkIYEj3zgWfNUDC0h9RS1pSYkVM/JljDD0Sm6vQmgnjI4HLNqeX3Kwp7MCnPynR
	 lGAJYicljVUgMkCNB/Z5GJj4R2pYb0IUHcJPyJ8C/2EfoNS+v0JwsCq2JABKCmsXKQw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=itq4iB59;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3D043606A684;
	Fri,  1 Jan 2027 00:43:16 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=itq4iB59
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 15B2D1F000C4;
	Fri,  1 Jan 2027 00:43:14 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798764195;
	bh=Jjbr+p86ko+zEgNvVy9gPjDbpEsTLXlR9LRNkCj9URE=;
	h=Subject:From:To:Cc:Date:In-Reply-To:References;
	b=itq4iB59ZmlRVqBmJG/DbZoi3WfMJe6XMMcdqVolPXvrB2c81CNn8efX7XgjjbPZg
	 L68dIge8qU6C+qhLU8nOAw2aN/dvv8b8zlCK+rudYmpN5M0aRz0BoQrY8kUDcjuDfY
	 BYuJ9HRKLpd5X/grvLm/TMIKVd5q8QMuFQXo5RD/Id7vFbAtU7URN2luR6yeCET/lb
	 yJ8OVbyxCicD5SsNamqCus1KjNJB42Yel4gpAabrKiurCaZKNnJBcwhEWqm1j5F5on
	 RZvXxX/z3WrSaa6NGZBUPMDdZ40ktKITtJIzEi50Cl7iQ9Q42H0Kw8wWFSb6rRPOnO
	 aTF3V+WmzgWVw==
Subject: Re: [PATCH net v11 5/6] selftests/bpf: add xdp_shrink_frags
From: netdev-bot+sashiko@kernel.org
To: sst@poczta.fm
Cc: davem@davemloft.net, edumazet@kernel.org, kuba@kernel.org,
 pabeni@redhat.com, ast@kernel.org, daniel@iogearbox.net, hawk@kernel.org,
 john.fastabend@gmail.com, sdf@fomichev.me, bpf@vger.kernel.org,
 netdev@vger.kernel.org, jiayuan.chen@linux.dev, phx0fer@gmail.com,
 maciej.fijalkowski@intel.com, tianyi@cloudflare.com, mfleming@cloudflare.com,
 tavip@google.com, toke@redhat.com, aleksander.lobakin@intel.com,
 lorenzo@kernel.org, lorenzo.bianconi@oss.qualcomm.com,
 ihor.solodrai@linux.dev, andrew+netdev@lunn.ch, willemb@google.com,
 horms@kernel.org, andrii@kernel.org, martin.lau@linux.dev, eddyz87@gmail.com,
 song@kernel.org, yonghong.song@linux.dev, jolsa@kernel.org, memxor@gmail.com,
 emil@etsalapatis.com, shuah@kernel.org, linux-kselftest@vger.kernel.org
Date: Fri, 01 Jan 2027 00:43:13 +0000
Message-ID: <179876419367.2435140.17118568525079368684@kernel.org>
In-Reply-To: <20261229094117.425334-6-sst@poczta.fm>
References: <20261229094117.425334-6-sst@poczta.fm>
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

Thank you for your contribution! Sashiko AI review found 6 potential
issue(s) to consider.

Critical: 0 · High: 0 · Medium: 2 · Low: 4

If you believe none of the issues are legitimate, please reply to each
issue of Medium severity or higher and explain why the AI is wrong.
If any of them are legitimate and you plan to respin, please let patchwork
know by including "pw-bot: cr" as a separate line at the end of your reply
(one such reply per series is enough).

New issues:
- [Medium] run_subtest() in
  tools/testing/selftests/bpf/prog_tests/xdp_shrink_frags.c calls…
- [Low] The comment in test_veth_tx() (xdp_shrink_frags.c, lines 349-352)
  says to send more than one ping because "page_pool notices a plain…
- [Low] run_subtest() in xdp_shrink_frags.c skips when either
  TAINT_BAD_PAGE or TAINT_WARN was set before the subtest, and it…
- [Low] selftests/bpf: test_tun() lacks error branch on writev() failure

Unanswered issues:
- [Medium] The tun and veth subtests of xdp_shrink_frags detect the wrong
  page free only through TAINT_BAD_PAGE, which needs check_pages_enabled.
- [Low] selftests/bpf: unconditional 6s ping stall in
  serial_test_xdp_shrink_frags()

--

selftests/bpf: add xdp_shrink_frags

This commit adds a serial BPF selftest with tun, veth and veth_tx subtests,
which attach an xdp.frags program that shrinks a whole frag away so that a
page_pool frag is freed. The subtests look for TAINT_BAD_PAGE and TAINT_WARN
to detect a page freed with the wrong memory type, and also check that a buff
with frags was really shrunk.

> diff --git a/tools/testing/selftests/bpf/prog_tests/xdp_shrink_frags.c b/tools/testing/selftests/bpf/prog_tests/xdp_shrink_frags.c
> new file mode 100644
> index 0000000000000..89802e77559c4
> --- /dev/null
> +++ b/tools/testing/selftests/bpf/prog_tests/xdp_shrink_frags.c

[ ... ]

> +/*
> + * A page freed the wrong way fails nothing the test can see, but the kernel
> + * reports it. A page_pool page freed as a plain page hits bad_page(), which
> + * prints "Bad page state ... page_pool leak" and sets TAINT_BAD_PAGE. A plain
> + * page returned to a page_pool drops a pp_ref_count reference nobody took,
> + * which page_pool WARNs about, setting TAINT_WARN. So check both bits around
> + * each subtest. They are global, so the test runs serially, and they stay set
> + * until reboot, so a subtest that starts with one of them set cannot tell and
> + * skips. bad_page() only checks freed pages when page checks are on
> + * (CONFIG_DEBUG_VM, check_pages=1, or a page debugging or hardening option
> + * such as init_on_alloc=1), so without them the first case passes.
> + */

[Severity: Medium]
Can the tun and veth subtests detect the wrong free on a kernel built from
the configs in tools/testing/selftests/bpf/config*?

Both rely on TAINT_BAD_PAGE, which is only reached behind a static key in
mm/page_alloc.c:__free_pages_prepare():

	if (is_check_pages_enabled()) {
		if (free_page_is_bad(page))
			bad++;

None of the selftest configs set CONFIG_DEBUG_VM, CONFIG_PAGE_POISONING or
an INIT_ON_* default. config.aarch64 and config.s390x set
CONFIG_DEBUG_PAGEALLOC=y, but not CONFIG_DEBUG_PAGEALLOC_ENABLE_DEFAULT.

With such a config and without the fixes, xdp_shrink() still increments
frags_shrunk and no taint bit is set, so both subtests report success. As
test_veth_tx() passes without the fixes by design, no subtest would then tell
a fixed kernel from an unfixed one.

The comment and the commit message describe the dependency, but they don't
say that the selftest configs leave page checks off, and run_subtest() prints
nothing about it.

Would it make sense to add an option such as CONFIG_INIT_ON_ALLOC_DEFAULT_ON=y
to the selftests config, or to print a notice and document check_pages=1?

> +static void run_subtest(void (*fn)(struct xdp_shrink_frags *skel),
> +			struct xdp_shrink_frags *skel)
> +{
> +	unsigned long before, after;

[ ... ]

> +	if (read_taint(&before)) {
> +		printf("%s:SKIP: cannot read /proc/sys/kernel/tainted\n",
> +		       __func__);
> +		test__skip();
> +		return;
> +	}
> +
> +	skel->bss->frags_shrunk = 0;
> +
> +	fn(skel);

[Severity: Medium]
Should the check of the taint bits in before come ahead of fn(skel) in
run_subtest()?

The commit message says "a subtest that starts with one of them set skips",
but here the subtest creates its devices, attaches its programs and sends all
its traffic, and is only marked as skipped afterwards.

If frags_shrunk stays 0, it is even reported as failed, because
test_progs.c:test__end_subtest() looks at error_cnt before skipped:

	if (subtest_state->error_cnt) {
		test_state->error_cnt++;
	} else {

On an unfixed kernel with CONFIG_DEBUG_VM=y, can this also crash the machine?
In a full run test_tun() sets TAINT_BAD_PAGE, and test_veth() then still sends
three 5000-byte pings:

first ping
  xdp_shrink()
    __xdp_return()
      page_frag_free()
        the refcount drops to 0 and bad_page() reports the page, but
        pool->frag_page still points to it

second or third ping
  page_pool_alloc_frag_netmem()
    can hand out the same page, without looking at its refcount
  xdp_shrink()
    __xdp_return()
      page_frag_free()
        put_page_testzero()
          VM_BUG_ON_PAGE(page_ref_count(page) == 0, page);

Could the check move right after the initial read_taint()? Could the commit
message also mention that running the veth subtest alone on an unfixed
CONFIG_DEBUG_VM kernel can hit this VM_BUG_ON_PAGE()?

> +
> +	if (before & TAINT_CHECKED) {
> +		printf("%s:SKIP: TAINT_BAD_PAGE or TAINT_WARN was set already\n",
> +		       __func__);
> +		test__skip();
> +		return;
> +	}

[Severity: Low]
Does this lose a failure that run_subtest() could still detect?

TAINT_CHECKED combines two independent bits, and the function returns here
without reading the taint again. If only TAINT_WARN was set before, from an
unrelated earlier warning, and fn(skel) then newly sets TAINT_BAD_PAGE, the
subtest is reported as skipped. The same happens with the two bits swapped.

The comment above the function says such a subtest "cannot tell", but that
only holds for the bit that was already set.

Would failing on after & ~before & TAINT_CHECKED keep that signal? If the skip
moves ahead of fn(skel) as suggested above, could it depend only on the bit
that the given subtest relies on?

> +
> +	if (!ASSERT_OK(read_taint(&after), "read_taint"))
> +		return;
> +	ASSERT_FALSE(after & TAINT_BAD_PAGE, "TAINT_BAD_PAGE");
> +	ASSERT_FALSE(after & TAINT_WARN, "TAINT_WARN");
> +}

[ ... ]

> +static void test_veth_tx(struct xdp_shrink_frags *skel)
> +{

[ ... ]

> +	/*
> +	 * Send more than one ping: page_pool notices a plain page returned
> +	 * to it when it allocates from that page again.
> +	 */

[Severity: Low]
Is this comment in test_veth_tx() accurate about where page_pool notices the
problem?

When the next fragment still fits in the current frag page,
net/core/page_pool.c:page_pool_alloc_frag_netmem() never looks at
pp_ref_count:

	pool->frag_users++;
	pool->frag_offset = *offset + size;
	return netmem;

The warning comes from page_pool_unref_netmem(), when the frag page is
drained:

	ret = atomic_long_sub_return(nr, pp_ref_count);
	WARN_ON(ret < 0);

That is reached from page_pool_drain_frag() when the next fragment no longer
fits, or from page_pool_free_frag() when the pool is destroyed, which also
happens when veth_cleanup() detaches the program.

Could the comment say that the check happens when page_pool drains the frag
page?

> +	SYS_NOFAIL("ip netns exec %s ping -q -s 5000 -c 3 -W 1 %s",
> +		   ns1.name, VETH_LOCAL_IP);

[Severity: Low]
Can this ping ever get a reply, or does it always run into its timeout?

In test_veth(), xdp_shrink() cuts 3000 bytes off the echo request with
bpf_xdp_adjust_tail() but leaves the IPv4 tot_len alone, so after
XDP_PASS the packet is dropped in net/ipv4/ip_input.c:ip_rcv_core():

	len = iph_totlen(skb, iph);
	if (skb->len < len) {
		drop_reason = SKB_DROP_REASON_PKT_TOO_SMALL;

In test_veth_tx(), which uses the same command, xdp_tx() bounces every
packet back to VETH_PEER, so the stack in ns0 never sees the request.

With -c 3, the default one second interval and -W 1, each ping then
takes about 3 seconds, so the two subtests add about 6 seconds of idle
waiting to every passing run on 4K pages. As this is a serial_test_*
function, test_progs runs it after the parallel workers are done, and
all of that goes straight into the total run time.

The subtests only need a few large packets to reach the XDP program,
not a reply. Could they send some 5000-byte UDP datagrams with sendto()
from within open_netns(ns1.name) instead? That should still go through
skb_pp_cow_data() in veth_convert_skb_to_xdp_buff(), and sending
several of them would keep the page_pool reuse that test_veth_tx()
wants, without the wait between packets.

[ ... ]

> @@ -0,0 +1,379 @@
> +// SPDX-License-Identifier: GPL-2.0
> +#include <test_progs.h>
> +#include <network_helpers.h>
> +#include <linux/if_tun.h>
> +#include <linux/if_ether.h>
> +#include <sys/uio.h>
> +#include <net/if.h>
> +#include <arpa/inet.h>
> +#include "xdp_shrink_frags.skel.h"
> +
> +/*
> + * An XDP program that shrinks into the frags frees a page_pool frag.
> + * skb-backed XDP copies the skb into page_pool memory when it cannot run on
> + * it as it is (skb_cow_data_for_xdp() for generic XDP, skb_pp_cow_data() for
> + * veth), but the shared rxq is registered as MEM_TYPE_PAGE_SHARED, so a buggy
> + * kernel frees the frag with page_frag_free() -> "Bad page state ...
> + * page_pool leak".
> + */
> +
> +#define TAP_NAME	"xdp_shrink0"
> +#define TAP_NETNS	"xdp_shrink_tap"
> +
> +#define NS_NAME_MAX_LEN	32
> +#define VETH_LOCAL	"xdp_shrinkA"
> +#define VETH_PEER	"xdp_shrinkB"
> +#define VETH_LOCAL_IP	"10.9.9.1"
> +#define VETH_PEER_IP	"10.9.9.2"
> +#define VETH_LOCAL_MAC	"02:00:00:00:00:01"
> +
> +/*
> + * skb_pp_cow_data() keeps up to one page in the linear part, so the packet
> + * sizes below only leave a frag (smaller than the 3000-byte shrink, so it is
> + * released as a whole) on 4K pages. Skip elsewhere rather than run a test
> + * that cannot tell a fixed kernel from a buggy one.
> + */
> +#define PAGE_SIZE_4K	4096
> +
> +/*
> + * Generous, so a loaded CI does not fail the assert prematurely; normally
> + * the first check already succeeds.
> + */
> +#define WAIT_ITERS	10000
> +#define WAIT_US		1000
> +
> +/* bits 5 and 9 of /proc/sys/kernel/tainted */
> +#define TAINT_BAD_PAGE		(1UL << 5)
> +#define TAINT_WARN		(1UL << 9)
> +#define TAINT_CHECKED		(TAINT_BAD_PAGE | TAINT_WARN)
> +
> +static void wait_for_prog(struct xdp_shrink_frags *skel)
> +{
> +	int i;
> +
> +	for (i = 0; i < WAIT_ITERS && !skel->bss->frags_shrunk; i++)
> +		usleep(WAIT_US);
> +}
> +
> +static int read_taint(unsigned long *taint)
> +{
> +	FILE *f;
> +	int n;
> +
> +	f = fopen("/proc/sys/kernel/tainted", "r");
> +	if (!f)
> +		return -errno;
> +	n = fscanf(f, "%lu", taint);
> +	fclose(f);
> +
> +	return n == 1 ? 0 : -EINVAL;
> +}
> +
> +/*
> + * A page freed the wrong way fails nothing the test can see, but the kernel
> + * reports it. A page_pool page freed as a plain page hits bad_page(), which
> + * prints "Bad page state ... page_pool leak" and sets TAINT_BAD_PAGE. A plain
> + * page returned to a page_pool drops a pp_ref_count reference nobody took,
> + * which page_pool WARNs about, setting TAINT_WARN. So check both bits around
> + * each subtest. They are global, so the test runs serially, and they stay set
> + * until reboot, so a subtest that starts with one of them set cannot tell and
> + * skips. bad_page() only checks freed pages when page checks are on
> + * (CONFIG_DEBUG_VM, check_pages=1, or a page debugging or hardening option
> + * such as init_on_alloc=1), so without them the first case passes.
> + */
> +static void run_subtest(void (*fn)(struct xdp_shrink_frags *skel),
> +			struct xdp_shrink_frags *skel)
> +{
> +	unsigned long before, after;
> +
> +	if (getpagesize() != PAGE_SIZE_4K) {
> +		printf("%s:SKIP: the packets only leave a frag on 4K pages\n",
> +		       __func__);
> +		test__skip();
> +		return;
> +	}
> +
> +	if (read_taint(&before)) {
> +		printf("%s:SKIP: cannot read /proc/sys/kernel/tainted\n",
> +		       __func__);
> +		test__skip();
> +		return;
> +	}
> +
> +	skel->bss->frags_shrunk = 0;
> +
> +	fn(skel);
> +
> +	if (before & TAINT_CHECKED) {
> +		printf("%s:SKIP: TAINT_BAD_PAGE or TAINT_WARN was set already\n",
> +		       __func__);
> +		test__skip();
> +		return;
> +	}
> +
> +	if (!ASSERT_OK(read_taint(&after), "read_taint"))
> +		return;
> +	ASSERT_FALSE(after & TAINT_BAD_PAGE, "TAINT_BAD_PAGE");
> +	ASSERT_FALSE(after & TAINT_WARN, "TAINT_WARN");
> +}
> +
> +static int create_tap_napi_frags(const char *ifname)
> +{
> +	struct ifreq ifr = {
> +		.ifr_flags = IFF_TAP | IFF_NO_PI | IFF_NAPI | IFF_NAPI_FRAGS,
> +	};
> +	int fd, err;
> +
> +	strscpy(ifr.ifr_name, ifname);
> +
> +	fd = open("/dev/net/tun", O_RDWR);
> +	if (fd < 0)
> +		return -errno;
> +
> +	err = ioctl(fd, TUNSETIFF, &ifr);
> +	if (err) {
> +		err = -errno;
> +		close(fd);
> +		return err;
> +	}
> +
> +	return fd;
> +}
> +
> +/*
> + * Similar to flow_dissector.c: writev() an IFF_NAPI_FRAGS tap to build a
> + * nonlinear skb that tun runs through do_xdp_generic().
> + */
> +static void test_tun(struct xdp_shrink_frags *skel)
> +{
> +	__u8 head[74], frag1[2048], frag2[2048];
> +	struct ethhdr *eth = (void *)head;
> +	int tap_fd = -1, ifindex, err;
> +	struct netns_obj *ns = NULL;
> +	struct iovec iov[3];
> +	ssize_t n;
> +
> +	ns = netns_new(TAP_NETNS, true);
> +	if (!ASSERT_OK_PTR(ns, "netns_new"))
> +		return;
> +
> +	tap_fd = create_tap_napi_frags(TAP_NAME);
> +	if (!ASSERT_GE(tap_fd, 0, "create_tap"))
> +		goto out;
> +
> +	SYS(out, "ip link set dev " TAP_NAME " up");
> +
> +	ifindex = if_nametoindex(TAP_NAME);
> +	if (!ASSERT_GT(ifindex, 0, "if_nametoindex"))
> +		goto out;
> +
> +	err = bpf_xdp_attach(ifindex, bpf_program__fd(skel->progs.xdp_shrink),
> +			     0, NULL);
> +	if (!ASSERT_OK(err, "bpf_xdp_attach"))
> +		goto out;
> +
> +	memset(head, 0, sizeof(head));
> +	memset(frag1, 0x41, sizeof(frag1));
> +	memset(frag2, 0x42, sizeof(frag2));
> +	eth->h_proto = htons(ETH_P_IP);
> +
> +	iov[0].iov_base = head;  iov[0].iov_len = sizeof(head);
> +	iov[1].iov_base = frag1; iov[1].iov_len = sizeof(frag1);
> +	iov[2].iov_base = frag2; iov[2].iov_len = sizeof(frag2);
> +
> +	n = writev(tap_fd, iov, ARRAY_SIZE(iov));
> +	ASSERT_EQ(n, sizeof(head) + sizeof(frag1) + sizeof(frag2), "writev");
> +
> +	wait_for_prog(skel);
> +	/* the shrink has to free a frag, or the subtest tests nothing */
> +	ASSERT_GT(skel->bss->frags_shrunk, 0, "frags_shrunk");
> +
> +	bpf_xdp_detach(ifindex, 0, NULL);
> +out:
> +	if (tap_fd >= 0)
> +		close(tap_fd);
> +	netns_free(ns);
> +}
> +
> +struct veth_ns {
> +	char name[NS_NAME_MAX_LEN];
> +	struct netns_obj *obj;
> +};
> +
> +/*
> + * Both veth ends live in their own namespace, so the traffic really crosses
> + * the pair and nothing is created in the caller's namespace. Call
> + * veth_cleanup() also when this fails.
> + */
> +static int veth_setup(struct veth_ns *ns0, struct veth_ns *ns1)
> +{
> +	if (!ASSERT_OK(append_tid(ns0->name, NS_NAME_MAX_LEN), "append_tid ns0"))
> +		return -1;
> +	if (!ASSERT_OK(append_tid(ns1->name, NS_NAME_MAX_LEN), "append_tid ns1"))
> +		return -1;
> +
> +	ns0->obj = netns_new(ns0->name, false);
> +	if (!ASSERT_OK_PTR(ns0->obj, "netns_new ns0"))
> +		return -1;
> +	ns1->obj = netns_new(ns1->name, false);
> +	if (!ASSERT_OK_PTR(ns1->obj, "netns_new ns1"))
> +		return -1;
> +
> +	SYS(fail, "ip -n %s link add %s mtu 8000 type veth peer name %s mtu 8000",
> +	    ns0->name, VETH_LOCAL, VETH_PEER);
> +	SYS(fail, "ip -n %s link set %s netns %s", ns0->name, VETH_PEER,
> +	    ns1->name);
> +	SYS(fail, "ip -n %s link set %s address %s", ns0->name, VETH_LOCAL,
> +	    VETH_LOCAL_MAC);
> +	SYS(fail, "ip -n %s addr add %s/24 dev %s", ns0->name, VETH_LOCAL_IP,
> +	    VETH_LOCAL);
> +	SYS(fail, "ip -n %s link set %s up", ns0->name, VETH_LOCAL);
> +	SYS(fail, "ip -n %s addr add %s/24 dev %s", ns1->name, VETH_PEER_IP,
> +	    VETH_PEER);
> +	SYS(fail, "ip -n %s link set %s up", ns1->name, VETH_PEER);
> +
> +	return 0;
> +fail:
> +	return -1;
> +}
> +
> +static void veth_detach(const struct veth_ns *ns, const char *dev)
> +{
> +	struct nstoken *nstoken;
> +	int ifindex;
> +
> +	if (!ns->obj)
> +		return;
> +
> +	nstoken = open_netns(ns->name);
> +	if (!nstoken)
> +		return;
> +
> +	ifindex = if_nametoindex(dev);
> +	if (ifindex)
> +		bpf_xdp_detach(ifindex, 0, NULL);
> +	close_netns(nstoken);
> +}
> +
> +/*
> + * Detaching the XDP programs waits for the NAPI polls that may still run
> + * them, so a late packet of this subtest does not run one during the next.
> + * Freeing the namespaces then takes the veth pair.
> + */
> +static void veth_cleanup(struct veth_ns *ns0, struct veth_ns *ns1)
> +{
> +	veth_detach(ns0, VETH_LOCAL);
> +	veth_detach(ns1, VETH_PEER);
> +	netns_free(ns1->obj);
> +	netns_free(ns0->obj);
> +}
> +
> +static int veth_attach(const char *ns, const char *dev, int prog_fd)
> +{
> +	struct nstoken *nstoken;
> +	int ifindex, err;
> +
> +	nstoken = open_netns(ns);
> +	if (!ASSERT_OK_PTR(nstoken, "open_netns"))
> +		return -1;
> +
> +	ifindex = if_nametoindex(dev);
> +	if (!ASSERT_GT(ifindex, 0, "if_nametoindex")) {
> +		close_netns(nstoken);
> +		return -1;
> +	}
> +
> +	err = bpf_xdp_attach(ifindex, prog_fd, 0, NULL);
> +	close_netns(nstoken);
> +
> +	return ASSERT_OK(err, "bpf_xdp_attach") ? 0 : -1;
> +}
> +
> +/*
> + * The large ping is a linear skb with less than XDP_PACKET_HEADROOM of
> + * headroom, so veth copies it into its page_pool, and the bytes that do not
> + * fit in the first page end up in a frag.
> + */
> +static void test_veth(struct xdp_shrink_frags *skel)
> +{
> +	struct veth_ns ns0 = { .name = "xdp_shrink_ns0-" };
> +	struct veth_ns ns1 = { .name = "xdp_shrink_ns1-" };
> +
> +	if (veth_setup(&ns0, &ns1))
> +		goto out;
> +
> +	if (veth_attach(ns0.name, VETH_LOCAL,
> +			bpf_program__fd(skel->progs.xdp_shrink)))
> +		goto out;
> +
> +	SYS_NOFAIL("ip netns exec %s ping -q -s 5000 -c 3 -W 1 %s",
> +		   ns1.name, VETH_LOCAL_IP);
> +
> +	wait_for_prog(skel);
> +	/* the shrink has to free a frag, or the subtest tests nothing */
> +	ASSERT_GT(skel->bss->frags_shrunk, 0, "frags_shrunk");
> +out:
> +	veth_cleanup(&ns0, &ns1);
> +}
> +
> +/*
> + * LOCAL copies the incoming skb and returns XDP_TX, so the buff is turned
> + * into an xdp_frame and bounced to PEER, which shrinks a frag of the frame.
> + * veth takes plain page references for the frame, so the page_pool mem type
> + * the buff ran with must not reach it, or PEER returns a plain page to a
> + * page_pool, which WARNs. Kernels from before the page_pool mem type on veth
> + * pass this too: their frames are MEM_TYPE_PAGE_SHARED already.
> + */
> +static void test_veth_tx(struct xdp_shrink_frags *skel)
> +{
> +	struct veth_ns ns0 = { .name = "xdp_shrink_tx0-" };
> +	struct veth_ns ns1 = { .name = "xdp_shrink_tx1-" };
> +
> +	if (veth_setup(&ns0, &ns1))
> +		goto out;
> +
> +	/*
> +	 * LOCAL bounces everything (incl. ARP) with XDP_TX, so pin a static
> +	 * neighbour to let the ping's payload actually reach it.
> +	 */
> +	SYS(out, "ip -n %s neigh add %s lladdr %s dev %s nud permanent",
> +	    ns1.name, VETH_LOCAL_IP, VETH_LOCAL_MAC, VETH_PEER);
> +
> +	if (veth_attach(ns0.name, VETH_LOCAL,
> +			bpf_program__fd(skel->progs.xdp_tx)))
> +		goto out;
> +	if (veth_attach(ns1.name, VETH_PEER,
> +			bpf_program__fd(skel->progs.xdp_shrink)))
> +		goto out;
> +
> +	/*
> +	 * Send more than one ping: page_pool notices a plain page returned
> +	 * to it when it allocates from that page again.
> +	 */
> +	SYS_NOFAIL("ip netns exec %s ping -q -s 5000 -c 3 -W 1 %s",
> +		   ns1.name, VETH_LOCAL_IP);
> +
> +	wait_for_prog(skel);
> +	/* the shrink has to free a frag, or the subtest tests nothing */
> +	ASSERT_GT(skel->bss->frags_shrunk, 0, "frags_shrunk");
> +out:
> +	veth_cleanup(&ns0, &ns1);
> +}
> +
> +void serial_test_xdp_shrink_frags(void)
> +{
> +	struct xdp_shrink_frags *skel;
> +
> +	skel = xdp_shrink_frags__open_and_load();
> +	if (!ASSERT_OK_PTR(skel, "skel_open_load"))
> +		return;
> +
> +	if (test__start_subtest("tun"))
> +		run_subtest(test_tun, skel);
> +	if (test__start_subtest("veth"))
> +		run_subtest(test_veth, skel);
> +	if (test__start_subtest("veth_tx"))
> +		run_subtest(test_veth_tx, skel);
> +
> +	xdp_shrink_frags__destroy(skel);
> +}

[Severity: Low]
Should test_tun() bail out here when writev() fails?

All the earlier setup checks in this function jump to out on failure,
but the result of this ASSERT_EQ() is ignored. If writev() returns an
error or a short count, no complete packet reaches xdp_shrink() and
frags_shrunk is expected to stay 0. wait_for_prog() then polls for all
of WAIT_ITERS * WAIT_US, which is at least 10 seconds in the serial
phase of test_progs, and the ASSERT_GT() on frags_shrunk reports a
second failure that only follows from the first one.

Could this be an if (!ASSERT_EQ(...)) that skips wait_for_prog() and the
frags_shrunk check, for example by jumping to a new label just before
bpf_xdp_detach(), so that the program is still detached and the tap fd
and the namespace are still released?

-- 
Sashiko AI review · https://netdev-ai.bots.linux.dev/sashiko/#/patchset/20261229094117.425334-1-sst%40poczta.fm
