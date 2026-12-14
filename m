Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.219.53
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797288927;
	b=BC2WZ/i1W3WAY22QFbcrpURP7JQ48SGW9rrejiF4quXBQh25sKMTpyY0sAtNUXCQ6TLf
	 RNWh87A4N3VLOTZ/5k0U007exaBMeO2XyMl4oqmTKvlE7CyIJ4sYjiqHUP8/pYEtyQL3t
	 UfQd9+JcXCcBR+v2zkyVacHv3rO0nlDGi51O7AAHq59krv3PCdjyJsLjvHQI+WU1LsGGb
	 vrOYbEHg1gp9if7am3ugDDNgdnw01ck+KMLoBXxOybswR5Tg7w3dwyoj8QFjAEfmFOzUF
	 yFaIZIHbGdOqcDzD3NO9oO3wDcbSpHd9jBhQ5DpwAP5RD9TlYXsuF4kcr4dvsCxeo4A==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797288927;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=uU/PPDoVKbNH1BujyfHZhsxO9Y61czn0THX2wZ6KqsE=;
	b=ilns95p+rQT9IGdonOxJJHX09mth8l3Bj1vcBYy7VyqPix1vFhxBE/IgxIsWHWtqimei
	 zk1RS5VHtvTl90Wta+mdjWqqHV/BGUg01YuSJMyk3jUPpnP1O4xjzVOWAHGfPqZ7dm61y
	 Z6oKFXtgLIimUubUpMfvJjBLd82OGzCoA6862bSuFiSbAflAGhirWCUKAGGM1bbCytr4T
	 J8+nE5ewMU4XKCaXwImx5Jd3VYztviq83jlBht6ExEv5zQhx+jhgyLx3iChO7s4ma5yS9
	 kzbvU8To47rSx0kWgJMFPUIkmgdeN4Fk2x4svAjdhMidew4Iz7UH3tzRP71h2acgL7w==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=none header.from=etsalapatis.com;
	spf=pass smtp.mailfrom=etsalapatis.com;
	dkim=pass header.d=etsalapatis.com header.i=@etsalapatis.com header.a=rsa-sha256 header.s=google header.b=nQbwoESh;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.219.53
Received: from mail-qv1-f53.google.com (mail-qv1-f53.google.com [209.85.219.53])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 57ABB606A31F
	for <bpf@vger.kernel.org>; Mon, 14 Dec 2026 22:55:27 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 57ABB606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=etsalapatis.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=etsalapatis.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=etsalapatis.com header.i=@etsalapatis.com header.a=rsa-sha256 header.s=google header.b=nQbwoESh
Received: by mail-qv1-f53.google.com with SMTP id 6a1803df08f44-923b32790c6so308026d6.3
        for <bpf@vger.kernel.org>; Mon, 14 Dec 2026 14:55:27 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797288926; cv=none;
        d=google.com; s=arc-20260327;
        b=bYB+UGU0BGVcAaYkgbwNZkj52HJWBERnZrtpnL4BPkJELpD/ur+O1OVLK6d8EQC861
         eljWE6dulXLlT4QXgHMkUupnuerVQWU6EsAPQlw2ziY+iC5l+P73eCVuPIUf3f2AWDPt
         WhBU49r+2veEvPHOfSCAa7O7Naxycd9FRYzaEFHDWjAfiUiOQoUzzHayUGc2nW+74x04
         9HDElOxeeSVsZr2FkykzHtEkZN2LWncMoe9daYr7JEdbzcZvKdXmvVMMpXV26nTmdu0X
         JcfHWKMaW4dzL/F6WXCsBNHDp1uy50AbfAdn5/+zD+kAyczJ880+V7k2f/Rw4SYIMNJl
         OgGw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=uU/PPDoVKbNH1BujyfHZhsxO9Y61czn0THX2wZ6KqsE=;
        fh=DosYhwJ3NVzNkEhL7GwqxI3HTaLOKPGPfavq7j7ZU5Q=;
        b=aVQp7DRFCqW6qF5hofSN4jFINsoIeYrulfhyEVLbCnOFi7NyBvqv3YisVIrcV+JuuN
         56+MGrCn183Sj9AKOYkWOCzGR5fUl4Fljtb3581fKMHLM0MczdsRMF2TyjaBPQ3iSOs/
         7hWC7mSSGsGO+k1WccFmecHv2IZpLuigyLa+4ntzYKBmdPTVG7O8qOMA0IrX6pkXCVwc
         n+L6UUZdj26X+yRlrj71/g5LIyd5FpVqv0fDtLBRj0x6XP+Z7bb8t2dqL8KOQFlooFGt
         YZwJpddBqOy1fdijB20Qe6l9D3mUOLuxSwgCDJqLecKfLmdxC4IkvhHBUGN4Y3grsV+d
         rwUg==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=etsalapatis.com; s=google; t=1797288926; x=1797893726; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=uU/PPDoVKbNH1BujyfHZhsxO9Y61czn0THX2wZ6KqsE=;
        b=nQbwoESh3E2F5wrB55ZzlE53j6BAdQ8Kxyqzw74NfF2fxTGtCQ8IA7nUz4+2wZQwYl
         mMWaUqxl0lir9tLY+LALSeV8gIoUZDRjpWT76IWync0ZMFq5ElGo4JvuFVZI7SVceKMd
         T8T2v4k0Yh3fmZ9KWTAMSthdBUrVIUiOYWOTIxo4e0fqmZK860Os5Vg5WmoITuP5IdKr
         51lOqdTiok++KSYkgF0FPuuT7XP2RCTHV4ir7O1VZHqM7V3DGxJiOFhRMQnpg0uwOcz3
         q6a30l8B5zP67pHyDNIeMvMVEhBx6JSIOU3X8+w/VOkm4QS9bQbeujcKnkvFHbd9g4F4
         XFPA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797288926; x=1797893726;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=uU/PPDoVKbNH1BujyfHZhsxO9Y61czn0THX2wZ6KqsE=;
        b=GFsY9Fm5mxU4mHzHfJx1vhSCsU6+itk8kxx3d/FrAflP9zNeQ8Rc6omIp0q7HHuEHm
         y0/uCvNFqtQlHFuiXjUGTXSeM07uplY5jWFtaJT0gIrN+tbudm5qECtsFQxhLcKZ6PF/
         m2dBaAOggelc0Ed68vZUIWuLtyC+IzBSQ5bAabTfUQcdnmp+VBR2rjQ9x0SVMO218SCq
         oe+03bFiCmQXunfa0RGSkMSCdaOvMvRWOjSCfUu5sNHgCErSNz6SE6EtPL5EaYwy/fII
         sUiIsJx4YXQ47Go5+/DRRG45YZp8HoH+8jVPQRL8Zi+tmcrTPPt3cYq399ZuarCZcSqv
         J7JA==
X-Forwarded-Encrypted: i=1; AL+hErFR5b2dC3YnmsQEY2a2af5lvkkwOGczeQOj/sOYX4xr/ZT7EMaYMHCS89wT2Fj6urPzG64=@vger.kernel.org
X-Gm-Message-State: AB4q+uEYA3LqSdlZq7hpbddDT/UnQ4vzmPPHoNQKTT7MLhRtRElfrUvF
	LAqjA1AakqPZHZeF31zP59a0jwQQ3RVS10m+Q2e7NQmzq3QnRAFuhBiH3zf3ebt7Y8VjD9Xpoft
	caZnIEVrRW38aw/84SJcYSlWz6h7zOedF9xllO55vnA==
X-Gm-Gg: AZFdTZeXO774H4NMnaiL7S9p0tVRSqvB7Q28qkc7Dy09A7T1lhIYq42KxssMqHzHQiD
	BOq2J/azJSjqKr2XBQCNxbmNp6T52ohiQ9Q6IiGG6fhUm5dvU1EHe6JrrkirInV+/avXfG6ADDE
	e61PIMo8WiFTilpn09GrKTamym/PBBeMRIxHQ9VnHzHo79lAxgHYXUmIS62HvsljR9nrlm4a66R
	v9VECLemrkSiBKpjRSdhYrq7ZXUjdiFdbrCxYWIsDpYB0KmQmayWyq2J+vcT93XbY9wLv091kKS
	PXFkmpD7XsOMrdR9K6PjWNejeWyr4zwH3cH5Gjb1u1gT8vHL+CzauBPsu0rEQmcv7K1APZ9sTfj
	62lq6OQZEwEahusaQfT35PGIAt7jPkfgFx9dmlbjNZHaG0HxAklYgzvM2p7Lfb96p9mcxvlx7AB
	xvHcMrHYWShUD1P8VCvQk/VMiKoHzW9n4D/A==
X-Received: by 2002:ad4:5aad:0:b0:921:e08e:e215 with SMTP id
 6a1803df08f44-92423bef566mr5404416d6.41.1797288926014; Mon, 14 Dec 2026
 14:55:26 -0800 (PST)
X-Mailing-List: bpf@vger.kernel.org
List-Id: <bpf.vger.kernel.org>
List-Post: <mailto:bpf@vger.kernel.org>
List-Help: <mailto:bpf+help@vger.kernel.org>
List-Subscribe: <mailto:bpf+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:bpf+unsubscribe@vger.kernel.org>
List-Owner: <mailto:bpf+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261124060357.11700-1-emil@etsalapatis.com> <20261124060357.11700-2-emil@etsalapatis.com>
 <DN38HGVL8JHQ.2ZVZQCKFXVA9T@gmail.com> <awWRZ9xCzWLnj_R6@thinkstation>
 <20261125140902.GE2668804@noisy.programming.kicks-ass.net>
 <DN4QLI2XAGO1.2DDIFJ49PNRPS@gmail.com> <20261126094403.GA49833@noisy.programming.kicks-ass.net>
 <aecebb39-47c9-4b0f-a076-ac0ddc7724d9@kernel.org> <DN5FM9P3X2P0.2IFD5DFBRELP1@gmail.com>
 <3a44dbfb-265f-4749-b411-9491a0bcf8c0@kernel.org> <DN5G409Y1VV6.FWWRMP1I8IB1@gmail.com>
 <CABFh=a5qr40EZaUrkdAVohffRebTEJfzTX-1PB=OBSv9csJDUg@mail.gmail.com> <7c53269d-c576-45d6-a43e-2ce489bf9c30@kernel.org>
In-Reply-To: <7c53269d-c576-45d6-a43e-2ce489bf9c30@kernel.org>
From: Emil Tsalapatis <emil@etsalapatis.com>
Date: Mon, 14 Dec 2026 22:55:13 +0000
X-Gm-Features: Aa3M54oCyD8vgAzPu1Ob67fCGvt-JVs41Rmvd0CfFCH-G6m6QeTm2WGah6SamBQ
Message-ID: <CABFh=a6izEGZiQP=d2KC9AWBVPzq7HGeachEZ9L4jxtOuUNCbw@mail.gmail.com>
Subject: Re: [PATCH bpf-next v1 1/4] bpf: Add call for selecting kmalloc or
 kmalloc_nolock at call time
To: "Vlastimil Babka (SUSE)" <vbabka@kernel.org>
Cc: Alexei Starovoitov <alexei.starovoitov@gmail.com>, 
	"David Hildenbrand (Arm)" <david@kernel.org>, Peter Zijlstra <peterz@infradead.org>, Harry Yoo <harry@kernel.org>, 
	bpf@vger.kernel.org, andrii@kernel.org, eddyz87@gmail.com, memxor@gmail.com, 
	daniel@iogearbox.net, Sebastian Andrzej Siewior <bigeasy@linutronix.de>, 
	Clark Williams <clrkwllms@kernel.org>, Steven Rostedt <rostedt@goodmis.org>, 
	linux-rt-devel@lists.linux.dev, Hao Li <hao.li@linux.dev>, 
	Andrew Morton <akpm@linux-foundation.org>, Suren Baghdasaryan <surenb@google.com>, 
	Michal Hocko <mhocko@suse.com>, Brendan Jackman <brendan.jackman@linux.dev>, 
	Johannes Weiner <hannes@cmpxchg.org>, Zi Yan <ziy@nvidia.com>, linux-mm@kvack.org, 
	Ingo Molnar <mingo@redhat.com>, Will Deacon <will@kernel.org>, Boqun Feng <boqun@kernel.org>, 
	Waiman Long <longman@redhat.com>, linux-kernel@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

On Thu, Dec 10, 2026 at 2:00=E2=80=AFPM Vlastimil Babka (SUSE)
<vbabka@kernel.org> wrote:
>
> On 12/9/26 21:30, Emil Tsalapatis wrote:
> > On Thu, Nov 26, 2026 at 9:04=E2=80=AFPM Alexei Starovoitov
> > <alexei.starovoitov@gmail.com> wrote:
> >>
> >> On Thu, Nov 26, 2026 at 12:45 PM David Hildenbrand (Arm) <david@kernel=
.org> wrote:
> >> >> Which part?
> >> >
> >> > kmalloc_nolock :)
> >>
> >> lol. Agree. I guess it is in some ways :)
> >>
> >> >> I don't see any new concepts of failure modes vs existing code.
> >> >
> >> > I hope we can sort out the rough edges.
> >>
> >> 100%
> >> That's the goal of this diff. It removes one of this rough edges
> >> for user's of kmalloc_nolock().
> >> Today it can return NULL when another CPU holds zone->lock
> >> or n->list_lock. It took long time to debug in production,
> >> since it didn't look like lock contention at all.
> >> With this short diff that rouge edge/corner case goes away
> >> and spurious NULL returns disappear.
> >
> > Following up on this, should we take in the initial BPF-side
> > adjustments and look into modifying
> > kmalloc_nolock later? Avoiding kmalloc_nolock calls whenever possible
>
> Are these BPF-side adjustments as in the original patch here, or differen=
t?
>
> While tracking the context (including being under raw_spin_lock or pi->lo=
ck)
> would be expensive by the kernel code, could bpf figure that out dependin=
g
> on where the given hook is attached, and provide that information from
> there? Or would that still require annotating all kinds of stuff in the c=
ode
> and risk missing something?
>

Sorry for the late reply. Yes, I mean the changes in the original patch I p=
osted
that does exactly that: If the context is sleepable it calls
kmalloc(GFP_KERNEL),
otherwise it calls kmalloc(GFP_NOWAIT) if possible and only resorts to
kmalloc_nolock
when necessary. The logic is completely in kernel/bpf/syscall, with no
changes to the
alloc logic.

From the original patch:

+void *bpf_map_kmalloc_maylock(const struct bpf_map *map, size_t size,
gfp_t flags)
+{
+ const gfp_t nolock_flags =3D __GFP_ACCOUNT | __GFP_ZERO |
+   __GFP_NOWARN | __GFP_NOMEMALLOC;
+ struct mem_cgroup *memcg, *old_memcg;
+ void *ptr =3D NULL;
+
+ bpf_map_memcg_enter(map, &old_memcg, &memcg);
+ if (IS_ENABLED(CONFIG_MEMCG))
+ flags |=3D __GFP_ACCOUNT;
+
+ /* Only try the spinning allocation when preemption disables are tracked.=
 */
+ if (IS_ENABLED(CONFIG_PREEMPT_COUNT) && can_spin_in_alloc() &&
+    size <=3D KMALLOC_MAX_CACHE_SIZE && !(flags & ~nolock_flags))
+ ptr =3D kmalloc(size, flags | GFP_NOWAIT | __GFP_NOMEMALLOC);
+ /* Allocation failed or kmalloc_nolock()-only context. */
+ if (!ptr)
+ ptr =3D kmalloc_nolock(size, flags, NUMA_NO_NODE);
+
+ bpf_map_memcg_exit(old_memcg, memcg);
+ return ptr;
+}

The patch as it is solves the issue for most users since they allocate from=
 a
context that is sleepable or where can_spin_in_alloc() is true.

> > and making kmalloc_nolock
> > more robust are orthogonal. It makes sense to use the least demanding
> > alloc call possible for a
> > given BPF call site imo.
>
