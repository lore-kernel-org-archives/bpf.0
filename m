Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=185.70.43.23
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798506957;
	b=ESI/vS7TYmnLcxIWeYAgFT+kFgrT2Nj/N6JkmZP5UWLkMs7BMIjZGOklCFQdhwJ/bSYN
	 OZrZOxAgsl+HIBG1nniZ+FXwVvH81kCPApjnEzWscqa5t/nQY8m5RGso5BF4HtHDp1HhR
	 nWIy3pDet9cprIX9NaBqDcQTQUaeIw8F9Rbik5SSjcymM2sSEl9JUoMCTEuQO/nN/zqQY
	 HDo6E6WY9VMBc2UaEXHyYUtyF/dqgc08a2ZL6YgZVKbIianxeiQ/ZpGqoYSMHNN0ML07t
	 Sw1bcyXzRfssBmv1xzmE2vkIPx6cfrs2IoaSKLgv7yMdpTtc5ezTDjr53BiXwVRL0xg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798506957;
	h=DMARC-Filter:DKIM-Signature:Date:To:From:Cc:Subject:Message-ID:
	 In-Reply-To:References:Feedback-ID:X-Pm-Message-ID:MIME-Version:
	 Content-Type:Content-Transfer-Encoding;
	bh=Bu/wkOf/bK4kba/sLJy6h5dXOVz4Cc4I+Xo3I8AbClw=;
	b=EpczG0A5btXoENWuuRcHVMhFMxkay1I3vDq8sgA/uqn4p9I2G55ZvxSAwZVMQTX9mDZI
	 qM9px3ceeRjFy2piYTf/DqDx9JjWg90+n6wFcE29FWGvk7VorNziMaY1onwVXfEQXM9RU
	 i3e1H97bAe+CJvc4VCyzQhUoAw8du2QJNYJ/YtWnTk8gYc/V7DXGz2WSAWt2BXmCTWroG
	 0SHU844zKhRq0VMZYCHAvCspOta5DeViB3V11sDhJK73KobqGIYeev7pqNqdrTYnmHNxi
	 72EM4Df6d4JF3pVMP3Z62BJHwqPs381lXG4TS4rs9+TAAO1bhFfAp7bXuV3rPldrFHw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=luke.archi;
	spf=pass smtp.mailfrom=luke.archi;
	dkim=pass header.d=luke.archi header.i=@luke.archi header.a=rsa-sha256 header.s=protonmail3 header.b=uNnDgeqy;
	arc=none smtp.remote-ip=185.70.43.23
Received: from mail-4323.protonmail.ch (mail-4323.protonmail.ch [185.70.43.23])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 134CB606A682;
	Tue, 29 Dec 2026 01:15:55 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 134CB606A682
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=luke.archi
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=luke.archi
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=luke.archi header.i=@luke.archi header.a=rsa-sha256 header.s=protonmail3 header.b=uNnDgeqy
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=luke.archi;
	s=protonmail3; t=1798506952; x=1798766152;
	bh=Bu/wkOf/bK4kba/sLJy6h5dXOVz4Cc4I+Xo3I8AbClw=;
	h=Date:To:From:Cc:Subject:Message-ID:In-Reply-To:References:
	 Feedback-ID:From:To:Cc:Date:Subject:Reply-To:Feedback-ID:
	 Message-ID:BIMI-Selector;
	b=uNnDgeqyYRCZ6TKILuTrZ3p3puWmaGu7TVQYO00cxGK27hPTZmDV/5X4J3zxHyfaY
	 l5mbdaoCjVt8dKDk9QiBMWY+uPdBNgeCEN2fk9/5VMwhlSMasWMH4rzpQObynHvD9i
	 M4Gu6F5gEtxTSa8qrsIspWcJ5RmcxDERlCQdECdgQLGuvjsTcyofSPorApweddYZuX
	 1vL9KMk0THCc0WFmi4Vhl9EAuQaIUD7Txe70GCg8e0HzK+NGKvK29kjXxMzC+5zH5t
	 nwmGYZketp6rcaxmbBheclcOmB3qsijE6XvXmFdxVDlTQz36z1rd3RXxZETF5ittIR
	 t8Rvwo4bydGCA==
Date: Tue, 29 Dec 2026 01:15:45 +0000
To: bpf@vger.kernel.org, Alexei Starovoitov <ast@kernel.org>, Daniel Borkmann <daniel@iogearbox.net>, Andrii Nakryiko <andrii@kernel.org>, Eduard Zingerman <eddyz87@gmail.com>, Kumar Kartikeya Dwivedi <memxor@gmail.com>
From: "Jinyuan (Luke) Lu" <t@luke.archi>
Cc: Martin KaFai Lau <martin.lau@linux.dev>, Song Liu <song@kernel.org>, Yonghong Song <yonghong.song@linux.dev>, Jiri Olsa <jolsa@kernel.org>, Emil Tsalapatis <emil@etsalapatis.com>, Ihor Solodrai <ihor.solodrai@linux.dev>, "David S. Miller" <davem@davemloft.net>, Eric Dumazet <edumazet@kernel.org>, Jakub Kicinski <kuba@kernel.org>, Paolo Abeni <pabeni@redhat.com>, Willem de Bruijn <willemb@google.com>, Simon Horman <horms@kernel.org>, Shuah Khan <shuah@kernel.org>, Jesper Dangaard Brouer <hawk@kernel.org>, John Fastabend <john.fastabend@gmail.com>, Stanislav Fomichev <sdf@fomichev.me>, linux-kernel@vger.kernel.org, netdev@vger.kernel.org, linux-kselftest@vger.kernel.org, James Sawyer <jamessawyer@outlook.com>, Sebastian Andrzej Siewior <bigeasy@linutronix.de>, Clark Williams <clrkwllms@kernel.org>, Steven Rostedt <rostedt@goodmis.org>, linux-rt-devel@lists.linux.dev, Thomas Gleixner <tglx@kernel.org>, Sahil Chandna <chandna.sahil@gmail.com>
Subject: [PATCH bpf 1/2] bpf: Leave the RCU section of a test run after a jiffy
Message-ID: <20261229011511.24743-2-t@luke.archi>
In-Reply-To: <20261229011511.24743-1-t@luke.archi>
References: <20261229011511.24743-1-t@luke.archi>
Feedback-ID: 108370102:user:proton
X-Pm-Message-ID: a7f19b7a6ae10cf5dc3b2d80b62a51739f781984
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

BPF_PROG_TEST_RUN repeats a program inside one RCU read section. It
leaves the section between two runs only if need_resched() is true. On a
preemptible kernel, the task can be preempted before this check: on return
from an interrupt, or in the local_bh_enable() after a run. That clears
the flag, but the read section stays open.

When a reader is preempted, RCU records the task, and the CPU can report a
quiescent state. A normal grace period then still waits for the task, but
no longer asks this CPU to reschedule.

A test run with a large repeat count can thus hold up RCU for seconds, or
for as long as it runs. I measured this with MEMBARRIER_CMD_GLOBAL, which
waits for RCU, during skb test runs with repeat=3D0xffffffff. The kernel is
x86-64 without KASAN or lockdep, with 2 CPUs, HZ=3D1000 and preempt=3Dfull.

With two test runs on one CPU, the only call took 19 s, about the time
remaining on their 20 s alarms after a warm-up of 1 s. With this change,
the median of 200 calls is 3 ms.

With one test run, the median goes from 500 ms to 106 ms, and the maximum
from 8 s to 106 ms.

The check worked as long as the loop disabled preemption, see commit
df1a2cb7c74b ("bpf/test_run: fix unkillable BPF_PROG_TEST_RUN"). For skb
and xdp programs this ended when migrate_disable() stopped disabling
preemption, for flow dissector and sk_lookup programs when their loops
switched to migrate_disable().

Leave the section also when jiffies has moved on since it was entered. All
callers already allow this between two runs. For an empty skb program, I
measured 19.5 ns per run before and after.

Leaving the section after every run would be simpler. But compared with the
unpatched kernel, it added about 9 ns per run (35 to 52%) for empty skb,
xdp and flow dissector programs. The timer kept running meanwhile, so the
reported duration went up too.

Fixes: 74d862b682f5 ("sched: Make migrate_disable/enable() independent of R=
T")
Fixes: 7c33e97a6ef5 ("bpf: Do not disable preemption in bpf_test_run().")
Signed-off-by: Jinyuan (Luke) Lu <t@luke.archi>
---
I also counted the check with kprobes on a KASAN kernel with preempt=3Dfull=
.
In a window of 25 seconds, need_resched() was true 0 times in 12.3 million
checks with a busy task on the same CPU, and 3 times in 14.1 million checks
without one.

Leaving the section more often is safe for the route of the skb:
seg6_lookup_nexthop() takes a reference for this reason, see commit
dcbda564e19b ("seg6: skip the route refcount in seg6local IPv6 lookups").

 net/bpf/test_run.c | 9 +++++++--
 1 file changed, 7 insertions(+), 2 deletions(-)

diff --git a/net/bpf/test_run.c b/net/bpf/test_run.c
index 8b8c4e9de..12952ae95 100644
--- a/net/bpf/test_run.c
+++ b/net/bpf/test_run.c
@@ -31,12 +31,14 @@
 struct bpf_test_timer {
 =09u32 i;
 =09u64 time_start, time_spent;
+=09unsigned long rcu_start;
 };
=20
 static void bpf_test_timer_enter(struct bpf_test_timer *t)
 =09__acquires(rcu)
 {
 =09rcu_read_lock_dont_migrate();
+=09t->rcu_start =3D jiffies;
 =09t->time_start =3D ktime_get_ns();
 }
=20
@@ -67,8 +69,11 @@ static bool bpf_test_timer_continue(struct bpf_test_time=
r *t, int iterations,
 =09=09goto reset;
 =09}
=20
-=09if (need_resched()) {
-=09=09/* During iteration: we need to reschedule between runs. */
+=09/* Preemption can clear need_resched() before this check, while the
+=09 * RCU read section stays open. So also leave it when jiffies advances.
+=09 */
+=09if (need_resched() || time_after(jiffies, t->rcu_start)) {
+=09=09/* During iteration: let RCU and other tasks make progress. */
 =09=09t->time_spent +=3D ktime_get_ns() - t->time_start;
 =09=09bpf_test_timer_leave(t);
 =09=09cond_resched();

