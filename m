Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=79.135.106.31
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798689217;
	b=OH+DoLrz1Shap76kdd9a/uS25CMQStgd74oq8pTzOFcZSeddh5V2ThJjI/85CgZVka0U
	 r24ef6An+oMtLPjZtX8TdZMv7/8I7lUTxKR6PdCs9i6ilJk4aFmNvzSUC6tlooLurj6XZ
	 jCKWIkXQOGtREmITOibaCvaWQIq1pDWeF45YFhnTRIqj1AN3CE53vWkfEIsbsBs+IAaNF
	 vtMu1cRFbJZoXvviXVFkzKPv7uf5yTne1gpFMMErscX+2uz3tV1H2/r27zmAzmgCRtFHc
	 H0F7wJ0tXmgepnUvixV95Ta/eh8V71bJGpztW+SFjBkUuffBzj3PAMZWk0Vfnxg8dAQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798689217;
	h=DMARC-Filter:DKIM-Signature:Date:To:From:Cc:Subject:Message-ID:
	 In-Reply-To:References:Feedback-ID:X-Pm-Message-ID:MIME-Version:
	 Content-Type:Content-Transfer-Encoding;
	bh=cjpJgU7ouBXsBNTHddlexoAM088harTJpRB2cwFDj24=;
	b=F+juAcx8TMzAbI19dhnJ7HPucokhQbi19PAu//nkVixpHHZgkwB3O403SW6DyyFBKhqw
	 3Hj/d6h2KRLkUmkCKL9S+fKpTPpBofhuQ5YXDo2jA1Nypeza4EW+GKg89L3cppe3wQcjX
	 f7coA/R7nhOl70+Q3ejbADGDZY3PqMfT3bIWBRzoiZlBeGv5SFFHA4IMsJ2CgkO2hRfmi
	 n+bJiNplSqi1GY6lG+4H2xTeS7PmrqqsXglSLsVmcpMumArwrs/l614ItM/HjWmwOK3EE
	 gdwAcEqoVh14ApmimcE6VUcM72JqF+FNGzziMGgtiwxcZIgkYKX5xJ8UtpsbZ4Czppg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=proton.me;
	spf=pass smtp.mailfrom=proton.me;
	dkim=pass header.d=proton.me header.i=@proton.me header.a=rsa-sha256 header.s=dqybsjoaa5fyzepvpqubupvxu4.protonmail2 header.b=scyAE7AW;
	arc=none smtp.remote-ip=79.135.106.31
Received: from mail-10631.protonmail.ch (mail-10631.protonmail.ch [79.135.106.31])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5FAD8606A31F;
	Thu, 31 Dec 2026 03:53:36 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 5FAD8606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=proton.me
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=proton.me
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=proton.me header.i=@proton.me header.a=rsa-sha256 header.s=dqybsjoaa5fyzepvpqubupvxu4.protonmail2 header.b=scyAE7AW
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=proton.me;
	s=dqybsjoaa5fyzepvpqubupvxu4.protonmail2; t=1798689213;
	x=1798948413; bh=cjpJgU7ouBXsBNTHddlexoAM088harTJpRB2cwFDj24=;
	h=Date:To:From:Cc:Subject:Message-ID:In-Reply-To:References:
	 Feedback-ID:From:To:Cc:Date:Subject:Reply-To:Feedback-ID:
	 Message-ID:BIMI-Selector;
	b=scyAE7AWemkLnsOqkATresi5C1HnCxwCmEftAbKgnwo8W7LfIHAaH7pQu9Dh7UxdJ
	 Vsbr5rPnQZuseydZTXaPRHQnu5b9tinr1WD8Ft0glRa0iNgnFPsy8QtUa8DqZj7NCC
	 +HiwSmgYR00QNeyZ4ssp9jMzpIKYeuU3jprnNuDIGpZuJgGLXh1ldg8Lal4WcUr4fD
	 hBPXnxeqjb+/9NbYxf1PmbUpFc7DYO0oLlU/iBZzYoC4bUhaF3/6fDWgCoPApCIHYV
	 tZnWk2u1ZSUL8Lr5Wkd+XbwA5TN3NUTXF88S1JLWBe9e0H9SRccNzHTLYq0qpaiaQd
	 JXnUf9+iYQWLQ==
Date: Thu, 31 Dec 2026 03:53:26 +0000
To: netdev@vger.kernel.org
From: Lee Keon-Hyeong <leegun25@proton.me>
Cc: bpf@vger.kernel.org, Andrea Mayer <andrea.mayer@uniroma2.it>, "David S.Miller" <davem@davemloft.net>, Eric Dumazet <edumazet@kernel.org>, Jakub Kicinski <kuba@kernel.org>, Paolo Abeni <pabeni@redhat.com>, Willem de Bruijn <willemb@google.com>, Simon Horman <horms@kernel.org>, Alexei Starovoitov <ast@kernel.org>, Daniel Borkmann <daniel@iogearbox.net>, Andrii Nakryiko <andrii@kernel.org>, Eduard Zingerman <eddyz87@gmail.com>, Kumar Kartikeya Dwivedi <memxor@gmail.com>, Martin KaFai Lau <martin.lau@linux.dev>, John Fastabend <john.fastabend@gmail.com>, Stanislav Fomichev <sdf@fomichev.me>, Stefano Salsano <stefano.salsano@uniroma2.it>, Hangbin Liu <hangbin.liu@linux.dev>
Subject: [PATCH net v4 3/3] selftests/bpf: test End.DT6 decapsulation in End.BPF
Message-ID: <20261231125250.989844-3-leegun25@proton.me>
In-Reply-To: <20261231125250.989844-0-leegun25@proton.me>
References: <20261231125250.989844-0-leegun25@proton.me>
Feedback-ID: 167971190:user:proton
X-Pm-Message-ID: da545ff44fb2c09dd5bbccd4689365c698eb3450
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

Add two local-delivery subtests to lwt_seg6local. Use a VRF
because seg6_lookup_nexthop() rejects loopback routes.

end_dt6_local checks UDP delivery after decapsulation.

end_dt6_ip6cb sends an outer IPv6 packet with a Hop-by-Hop header
and an SRH. Without the IP6CB reset, nhoff points into the inner
payload instead of the IPv6 nexthdr field.

Check the raw socket payload with or without the inner IPv6 header
so the test does not depend on the transport header fix. Write
to skb->cb to exercise control block save and restore.

Disable DAD on veth addresses to avoid source address selection
failures. Include linux/seg6.h after the selftest headers to
avoid IPv6 type redefinitions on musl.

Each new subtest failed without its corresponding fix and passed
with that fix alone. All three subtests pass with both fixes
applied.

Signed-off-by: Lee Keon-Hyeong <leegun25@proton.me>
---
Changes in v4:
- Disable DAD on veth addresses to avoid source address selection
  failures.
- Fix the include order for musl builds.
- Fix the multi-line comment style.

 .../selftests/bpf/prog_tests/lwt_seg6local.c  | 191 ++++++++++++++++--
 .../selftests/bpf/progs/test_lwt_seg6local.c  |  25 +++
 2 files changed, 198 insertions(+), 18 deletions(-)

diff --git a/tools/testing/selftests/bpf/prog_tests/lwt_seg6local.c b/tools=
/testing/selftests/bpf/prog_tests/lwt_seg6local.c
index 1b25d5c5f8f..b7470cd4e74 100644
--- a/tools/testing/selftests/bpf/prog_tests/lwt_seg6local.c
+++ b/tools/testing/selftests/bpf/prog_tests/lwt_seg6local.c
@@ -19,16 +19,24 @@
  * - fd00::3 : apply an End.T action to fd00::4, through routing table 117
  *
  * fd00::4 is a simple Segment Routing node decapsulating the inner IPv6 p=
acket.
- * Each End.BPF action will validate the operations applied on the SRH by =
the
- * previous BPF program in the chain, otherwise the packet is dropped.
+ * In forwarding, each End.BPF action validates the previous program's SRH
+ * changes, otherwise the packet is dropped.
  *
- * An UDP datagram is sent from fb00::1 to fb00::6. The test succeeds if t=
his
- * datagram can be read on NS6 when binding to fb00::6.
+ * A UDP datagram is sent from fb00::1 to fb00::6. The forwarding test
+ * receives it in NS6, while end_dt6_local receives it in NS5 via a VRF
+ * local route after End.DT6 decapsulation. In local-delivery tests, fd00:=
:3
+ * runs End.DT6 instead of End.T.
+ *
+ * The end_dt6_ip6cb test sends an IPv6 packet with a Hop-by-Hop
+ * header and an SRH from NS4, and verifies delivery of the inner
+ * packet to a raw socket in NS5.
  */
=20
 #include "network_helpers.h"
 #include "test_progs.h"
=20
+#include <linux/seg6.h>
+
 #define NETNS_BASE "lwt-seg6local-"
 #define BPF_FILE "test_lwt_seg6local.bpf.o"
=20
@@ -61,9 +69,9 @@ static int setup(void)
 =09=09SYS(fail, "ip -n %s%d link set dev veth%d up", NETNS_BASE, next_ns, =
peer_id);
=20
 =09=09/* All link scope addresses to veths */
-=09=09SYS(fail, "ip -n %s%d -6 addr add fb00::%d%d/16 dev veth%d scope lin=
k",
+=09=09SYS(fail, "ip -n %s%d -6 addr add fb00::%d%d/16 dev veth%d scope lin=
k nodad",
 =09=09    NETNS_BASE, ns, local_id, peer_id, local_id);
-=09=09SYS(fail, "ip -n %s%d -6 addr add fb00::%d%d/16 dev veth%d scope lin=
k",
+=09=09SYS(fail, "ip -n %s%d -6 addr add fb00::%d%d/16 dev veth%d scope lin=
k nodad",
 =09=09    NETNS_BASE, next_ns, peer_id, local_id, peer_id);
 =09}
=20
@@ -111,29 +119,151 @@ static int setup(void)
=20
 #define SERVER_PORT 7330
 #define CLIENT_PORT 2121
-void test_lwt_seg6local(void)
+#define IP6CB_TEST_PROTO 253
+
+static int bind_server_vrf(int fd, void *opts)
 {
+=09const char *device =3D opts;
+
+=09return setsockopt(fd, SOL_SOCKET, SO_BINDTODEVICE,
+=09=09=09  device, strlen(device) + 1);
+}
+
+enum dt6_test {
+=09FORWARDING,
+=09DT6_LOCAL,
+=09DT6_IP6CB,
+};
+
+/* Keep the stale nhoff within the inner packet to avoid relying on KASAN.=
 */
+static int send_hbh_packet(void)
+{
+=09struct {
+=09=09struct ipv6hdr outer;
+=09=09struct ipv6_opt_hdr hbh;
+=09=09__u8 padding[6];
+=09=09struct ipv6_sr_hdr srh;
+=09=09struct in6_addr segments[3];
+=09=09struct ipv6hdr inner;
+=09=09char payload[7];
+=09} pkt =3D {};
+=09struct sockaddr_in6 dst =3D { .sin6_family =3D AF_INET6 };
+=09size_t len =3D offsetof(typeof(pkt), payload) + sizeof(pkt.payload);
+=09struct nstoken *nstoken;
+=09int fd, err, ret =3D -1;
+=09ssize_t bytes;
+
+=09nstoken =3D open_netns(NETNS_BASE "4");
+=09if (!ASSERT_OK_PTR(nstoken, "open sender ns"))
+=09=09return -1;
+
+=09fd =3D socket(AF_INET6, SOCK_RAW, IPPROTO_RAW);
+=09if (!ASSERT_OK_FD(fd, "raw socket"))
+=09=09goto out;
+=09err =3D setsockopt(fd, SOL_SOCKET, SO_BINDTODEVICE,
+=09=09=09 "veth7", sizeof("veth7"));
+=09if (!ASSERT_OK(err, "bind raw device"))
+=09=09goto close_fd;
+
+=09pkt.outer.version =3D 6;
+=09pkt.outer.payload_len =3D htons(len - sizeof(pkt.outer));
+=09pkt.outer.nexthdr =3D IPPROTO_HOPOPTS;
+=09pkt.outer.hop_limit =3D 64;
+=09inet_pton(AF_INET6, "fb00::78", &pkt.outer.saddr);
+=09inet_pton(AF_INET6, "fb00::87", &pkt.outer.daddr);
+=09/* Eight-byte HBH header with six Pad1 options. */
+=09pkt.hbh.nexthdr =3D IPPROTO_ROUTING;
+=09pkt.srh.nexthdr =3D IPPROTO_IPV6;
+=09pkt.srh.hdrlen =3D (sizeof(pkt.srh) + sizeof(pkt.segments)) / 8 - 1;
+=09pkt.srh.type =3D IPV6_SRCRT_TYPE_4;
+=09/* Three segments, including the initial local destination. */
+=09pkt.srh.first_segment =3D ARRAY_SIZE(pkt.segments) - 1;
+=09pkt.srh.segments_left =3D pkt.srh.first_segment;
+=09inet_pton(AF_INET6, "fd00::4", &pkt.segments[0]);
+=09inet_pton(AF_INET6, "fd00::3", &pkt.segments[1]);
+=09pkt.segments[2] =3D pkt.outer.daddr;
+=09pkt.inner.version =3D 6;
+=09pkt.inner.payload_len =3D htons(sizeof(pkt.payload));
+=09pkt.inner.nexthdr =3D IP6CB_TEST_PROTO;
+=09pkt.inner.hop_limit =3D 64;
+=09inet_pton(AF_INET6, "fb00::1", &pkt.inner.saddr);
+=09inet_pton(AF_INET6, "fb00::6", &pkt.inner.daddr);
+=09memcpy(pkt.payload, "foobar", sizeof(pkt.payload));
+
+=09dst.sin6_addr =3D pkt.outer.daddr;
+=09bytes =3D sendto(fd, &pkt, len, 0, (struct sockaddr *)&dst, sizeof(dst)=
);
+=09if (ASSERT_EQ(bytes, len, "send HBH packet"))
+=09=09ret =3D 0;
+close_fd:
+=09close(fd);
+out:
+=09close_netns(nstoken);
+=09return ret;
+}
+
+static void run_lwt_seg6local(enum dt6_test test)
+{
+=09struct network_helper_opts server_opts =3D {
+=09=09.proto =3D test =3D=3D DT6_IP6CB ? IP6CB_TEST_PROTO : 0,
+=09=09.post_socket_cb =3D bind_server_vrf,
+=09=09.cb_opts =3D "vrf-dt6",
+=09};
+=09bool local_dt6 =3D test !=3D FORWARDING;
 =09struct sockaddr_in6 server_addr =3D {};
 =09const char *ns1 =3D NETNS_BASE "1";
-=09const char *ns6 =3D NETNS_BASE "6";
+=09const char *server_ns =3D local_dt6 ? NETNS_BASE "5" : NETNS_BASE "6";
 =09struct nstoken *nstoken =3D NULL;
 =09const char foobar[] =3D "foobar";
 =09ssize_t bytes;
-=09int sfd, cfd;
-=09char buf[7];
+=09int sfd, cfd =3D -1;
+=09char buf[sizeof(struct ipv6hdr) + sizeof(foobar)];
=20
 =09if (!ASSERT_OK(setup(), "setup"))
 =09=09goto out;
=20
-=09nstoken =3D open_netns(ns6);
-=09if (!ASSERT_OK_PTR(nstoken, "open ns6"))
+=09if (local_dt6) {
+=09=09SYS(out, "ip -n %s5 link add vrf-dt6 type vrf table 118", NETNS_BASE=
);
+=09=09SYS(out, "ip -n %s5 link set dev vrf-dt6 up", NETNS_BASE);
+=09=09SYS(out, "ip -n %s5 link set dev veth8 master vrf-dt6", NETNS_BASE);
+=09=09SYS(out, "ip -n %s5 -6 addr replace fb00::87/16 dev veth8 scope link=
 nodad",
+=09=09    NETNS_BASE);
+=09=09SYS(out, "ip -n %s5 -6 addr add fb00::6/128 dev vrf-dt6 nodad", NETN=
S_BASE);
+=09=09SYS(out,
+=09=09    "ip -n %s5 -6 route add fd00::3 table 118 encap seg6local action=
 End.BPF endpoint obj %s sec end_dt6 dev veth8",
+=09=09    NETNS_BASE, BPF_FILE);
+=09=09if (test =3D=3D DT6_IP6CB) {
+=09=09=09SYS(out, "ip -n %s4 -6 route add fb00::87 dev veth7", NETNS_BASE)=
;
+=09=09=09SYS(out, "ip netns exec %s5 sysctl -wq net.ipv6.conf.all.seg6_ena=
bled=3D1",
+=09=09=09    NETNS_BASE);
+=09=09=09SYS(out, "ip netns exec %s5 sysctl -wq net.ipv6.conf.veth8.seg6_e=
nabled=3D1",
+=09=09=09    NETNS_BASE);
+=09=09=09SYS(out,
+=09=09=09    "ip netns exec %s5 sysctl -wq net.ipv6.conf.vrf-dt6.seg6_enab=
led=3D1",
+=09=09=09    NETNS_BASE);
+=09=09=09SYS(out,
+=09=09=09    "ip -n %s5 -6 route replace fd00::3 table 118 encap seg6local=
 action End.BPF endpoint obj %s sec end_dt6_cb dev veth8",
+=09=09=09    NETNS_BASE, BPF_FILE);
+=09=09}
+=09}
+
+=09nstoken =3D open_netns(server_ns);
+=09if (!ASSERT_OK_PTR(nstoken, "open server ns"))
 =09=09goto out;
=20
-=09sfd =3D start_server_str(AF_INET6, SOCK_DGRAM, "fb00::6", SERVER_PORT, =
NULL);
+=09sfd =3D start_server_str(AF_INET6, test =3D=3D DT6_IP6CB ? SOCK_RAW : S=
OCK_DGRAM,
+=09=09=09       "fb00::6", test =3D=3D DT6_IP6CB ? 0 : SERVER_PORT,
+=09=09=09       local_dt6 ? &server_opts : NULL);
 =09if (!ASSERT_OK_FD(sfd, "start server"))
 =09=09goto close_netns;
=20
 =09close_netns(nstoken);
+=09nstoken =3D NULL;
+
+=09if (test =3D=3D DT6_IP6CB) {
+=09=09if (!ASSERT_OK(send_hbh_packet(), "send HBH"))
+=09=09=09goto close_server;
+=09=09goto receive;
+=09}
=20
 =09nstoken =3D open_netns(ns1);
 =09if (!ASSERT_OK_PTR(nstoken, "open ns1"))
@@ -146,7 +276,7 @@ void test_lwt_seg6local(void)
 =09close_netns(nstoken);
 =09nstoken =3D NULL;
=20
-=09/* Send a packet larger than MTU */
+=09/* Send the UDP payload through the SRH processing chain. */
 =09server_addr.sin6_family =3D AF_INET6;
 =09server_addr.sin6_port =3D htons(SERVER_PORT);
 =09if (!ASSERT_EQ(inet_pton(AF_INET6, "fb00::6", &server_addr.sin6_addr), =
1,
@@ -158,14 +288,29 @@ void test_lwt_seg6local(void)
 =09if (!ASSERT_EQ(bytes, sizeof(foobar), "send packet"))
 =09=09goto close_client;
=20
+receive:
 =09/* Verify we received all expected bytes */
 =09bytes =3D read(sfd, buf, sizeof(buf));
-=09if (!ASSERT_EQ(bytes, sizeof(buf), "receive packet"))
-=09=09goto close_client;
-=09ASSERT_STREQ(buf, foobar, "check udp packet");
+=09if (test =3D=3D DT6_IP6CB) {
+=09=09/*
+=09=09 * The raw socket may also receive the IPv6 header
+=09=09 * if the transport header has not been fixed.
+=09=09 */
+=09=09if (!ASSERT_TRUE(bytes =3D=3D sizeof(foobar) ||
+=09=09=09=09 bytes =3D=3D sizeof(struct ipv6hdr) + sizeof(foobar),
+=09=09=09=09 "receive raw packet"))
+=09=09=09goto close_client;
+=09=09ASSERT_MEMEQ(buf + bytes - sizeof(foobar), foobar,
+=09=09=09     sizeof(foobar), "check raw payload");
+=09} else {
+=09=09if (!ASSERT_EQ(bytes, sizeof(foobar), "receive packet"))
+=09=09=09goto close_client;
+=09=09ASSERT_MEMEQ(buf, foobar, sizeof(foobar), "check udp packet");
+=09}
=20
 close_client:
-=09close(cfd);
+=09if (cfd >=3D 0)
+=09=09close(cfd);
 close_server:
 =09close(sfd);
 close_netns:
@@ -174,3 +319,13 @@ void test_lwt_seg6local(void)
 out:
 =09cleanup();
 }
+
+void test_lwt_seg6local(void)
+{
+=09if (test__start_subtest("forwarding"))
+=09=09run_lwt_seg6local(FORWARDING);
+=09if (test__start_subtest("end_dt6_local"))
+=09=09run_lwt_seg6local(DT6_LOCAL);
+=09if (test__start_subtest("end_dt6_ip6cb"))
+=09=09run_lwt_seg6local(DT6_IP6CB);
+}
diff --git a/tools/testing/selftests/bpf/progs/test_lwt_seg6local.c b/tools=
/testing/selftests/bpf/progs/test_lwt_seg6local.c
index fed66f36adb..27a18a3753a 100644
--- a/tools/testing/selftests/bpf/progs/test_lwt_seg6local.c
+++ b/tools/testing/selftests/bpf/progs/test_lwt_seg6local.c
@@ -425,4 +425,29 @@ int __inspect_t(struct __sk_buff *skb)
 =09return BPF_REDIRECT;
 }
=20
+static __always_inline int end_dt6(struct __sk_buff *skb)
+{
+=09int table =3D 118;
+
+=09if (bpf_lwt_seg6_action(skb, SEG6_LOCAL_ACTION_END_DT6,
+=09=09=09=09&table, sizeof(table)))
+=09=09return BPF_DROP;
+
+=09return BPF_REDIRECT;
+}
+
+SEC("end_dt6")
+int __end_dt6(struct __sk_buff *skb)
+{
+=09return end_dt6(skb);
+}
+
+SEC("end_dt6_cb")
+int __end_dt6_cb(struct __sk_buff *skb)
+{
+=09/* Exercise BPF control block save and restore. */
+=09skb->cb[0] =3D 0;
+=09return end_dt6(skb);
+}
+
 char __license[] SEC("license") =3D "GPL";
--=20
2.56.1


